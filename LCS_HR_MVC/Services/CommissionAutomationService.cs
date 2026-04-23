using System;
using Dapper;
using Hangfire;
using LCS_HR_MVC.Data;
using LCS_HR_MVC.Hubs;
using LCS_HR_MVC.Models;
using LCS_HR_MVC.Models.Payroll;
using Microsoft.AspNetCore.SignalR;
using Microsoft.Extensions.Configuration;
using MySql.Data.MySqlClient;

namespace LCS_HR_MVC.Services
{
    public class CommissionAutomationService : ICommissionAutomationService
    {
        private readonly IDbConnectionFactory _connectionFactory;
        private readonly IPayrollService _payrollService;
        private readonly IHubContext<CommissionProgressHub, ICommissionProgressClient> _hubContext;
        private readonly ILogger<CommissionAutomationService> _logger;
        private readonly IBackgroundJobClient _backgroundJobClient;
        private readonly IConfiguration _configuration;
        private readonly ICommissionExecutionHistoryService _executionHistory;

        private static readonly string[] CommissionTypes =
        {
            "CashCommission",
            "CodCommission",
            "OverLandCommission",
            "ReturnCodCommission",
            "CommissionProcess",
            "FinalCommission"
        };

        // Fallback user ID for the "Automation" system account (userID = 210 in lcs_users)
        private const string AutomationUserId = "210";
        private const int ActiveAutomationPendingWindowHours = 12;

        private static string QualifyHrTable(string tableName) => $"lcs_hr.{tableName}";

        private static string CashConsignmentsTable => QualifyHrTable(AcTestTableNames.T_CashConsignments);
        private static string CodCommissionTable => QualifyHrTable(AcTestTableNames.T_CodCommission);
        private static string OleCommissionProcessTable => QualifyHrTable(AcTestTableNames.T_OleCommissionProcess);
        private static string CodReturnCommissionProcessTable => QualifyHrTable(AcTestTableNames.T_CodReturnCommissionProc);
        private static string CommissionProcessTable => QualifyHrTable(AcTestTableNames.T_CommissionProcess);

        private bool SkipFinalCommissionInTestMode =>
            AcTestTableNames.IsTestMode
            && _configuration.GetValue<bool>("CommissionSettings:TestMode_SkipFinalCommission");

        public CommissionAutomationService(
            IDbConnectionFactory connectionFactory,
            IPayrollService payrollService,
            IHubContext<CommissionProgressHub, ICommissionProgressClient> hubContext,
            ILogger<CommissionAutomationService> logger,
            IBackgroundJobClient backgroundJobClient,
            IConfiguration configuration,
            ICommissionExecutionHistoryService executionHistory)
        {
            _connectionFactory  = connectionFactory;
            _payrollService     = payrollService;
            _hubContext         = hubContext;
            _logger             = logger;
            _backgroundJobClient = backgroundJobClient;
            _configuration      = configuration;
            _executionHistory   = executionHistory;
        }

        // Called by the recurring Hangfire job so DateTime.Now is evaluated at fire time
        public Task TriggerScheduledAsync()
        {
            var now = DateTime.Now;
            return StartAutomationAsync(now.Year, now.Month, "Scheduled", AutomationUserId);
        }

        // ── Schema auto-migration ─────────────────────────────────────────────────
        // Adds triggered_by / triggered_by_user_id columns to hr_commission_automation_log
        // if they do not already exist. Safe to call on every request — INFORMATION_SCHEMA
        // check is fast and the ALTER only runs once in the lifetime of the table.
        private async Task EnsureLogTableSchemaAsync(MySqlConnection connection)
        {
            var colCount = await connection.ExecuteScalarAsync<int>(
                @"SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
                  WHERE TABLE_SCHEMA = DATABASE()
                    AND TABLE_NAME   = 'hr_commission_automation_log'
                    AND COLUMN_NAME  = 'triggered_by'");

            if (colCount == 0)
            {
                await connection.ExecuteAsync(
                    @"ALTER TABLE hr_commission_automation_log
                        ADD COLUMN triggered_by         VARCHAR(100) NULL AFTER job_run_id,
                        ADD COLUMN triggered_by_user_id VARCHAR(20)  NULL AFTER triggered_by");

                _logger.LogInformation(
                    "DB schema upgraded: added triggered_by + triggered_by_user_id to hr_commission_automation_log");
            }
        }

        public async Task<string> StartAutomationAsync(int year, int month, string triggeredBy, string userId)
        {
            using var connection = _connectionFactory.CreateConnection() as MySqlConnection
                ?? throw new InvalidOperationException("Cannot create database connection.");
            await connection.OpenAsync();

            await EnsureLogTableSchemaAsync(connection);

            var existingEntries = (await connection.QueryAsync<CommissionAutomationLogEntry>(
                @"SELECT id AS Id, job_run_id AS JobRunId,
                         triggered_by AS TriggeredBy, triggered_by_user_id AS TriggeredByUserId,
                         year AS Year, month AS Month,
                         commission_type AS CommissionType, city_code AS CityCode, city_name AS CityName,
                         status AS Status, progress_pct AS ProgressPct, started_at AS StartedAt,
                         completed_at AS CompletedAt, error_message AS ErrorMessage,
                         retry_count AS RetryCount, processed_count AS ProcessedCount,
                         total_count AS TotalCount, created_at AS CreatedAt, updated_at AS UpdatedAt
                  FROM hr_commission_automation_log
                  WHERE year = @Year AND month = @Month
                  ORDER BY id ASC",
                new { Year = year, Month = month })).ToList();

            string jobRunId;
            var pendingFreshThreshold = DateTime.Now.AddHours(-ActiveAutomationPendingWindowHours);
            var activeEntries = existingEntries
                .Where(e => e.Status == "Running"
                    || (e.Status == "Pending" && e.UpdatedAt >= pendingFreshThreshold))
                .ToList();

            if (activeEntries.Any())
            {
                string activeJobRunId = activeEntries
                    .OrderByDescending(e => e.UpdatedAt)
                    .Select(e => e.JobRunId)
                    .First();

                _logger.LogWarning(
                    "Commission automation for {Year}/{Month} already has an active or freshly queued run ({JobRunId}) — skipping duplicate enqueue.",
                    year, month, activeJobRunId);
                return activeJobRunId;
            }

            IReadOnlyDictionary<string, AutomationCityValidation> cityValidationLookup =
                (await LoadAutomationCityValidationsAsync(connection))
                .ToDictionary(static city => city.Code, StringComparer.OrdinalIgnoreCase);

            if (existingEntries.Any())
            {
                // "Incomplete" = anything that is not a terminal done/skip state.
                // AlreadyProcessed / Skipped are treated as "done" — re-running them is pointless.
                var incompleteEntries = existingEntries
                    .Where(e => e.Status is not ("Completed" or "AlreadyProcessed" or "Skipped"))
                    .ToList();

                if (incompleteEntries.Any())
                {
                    // ── Preserve history: do NOT overwrite existing rows ───────────────
                    // Old Failed / Pending rows remain as permanent historical records.
                    // New Pending rows are inserted for each incomplete entry so that
                    // AllLogEntries accumulates both old (failure) and new (fresh attempt).
                    jobRunId = GenerateJobRunId();

                    var retryableEntries = incompleteEntries
                        .Where(e => e.RetryCount < 3)
                        .Select(e => (e.CityCode, e.CityName, e.CommissionType))
                        .Distinct()
                        .ToList();

                    var entriesToRetry = retryableEntries
                        .Where(entry =>
                            cityValidationLookup.TryGetValue(entry.CityCode, out var cityValidation)
                            && cityValidation.IsValid)
                        .ToList();

                    foreach (var skippedEntry in retryableEntries.Except(entriesToRetry))
                    {
                        if (cityValidationLookup.TryGetValue(skippedEntry.CityCode, out var cityValidation))
                        {
                            _logger.LogWarning(
                                "Skipping automation retry enqueue for {CityCode} {CityName} because city configuration is incomplete: {Reason}",
                                skippedEntry.CityCode,
                                skippedEntry.CityName,
                                cityValidation.SkipReason);
                        }
                    }

                    foreach (var (cityCode, cityName, commType) in entriesToRetry)
                    {
                        await connection.ExecuteAsync(
                            @"INSERT INTO hr_commission_automation_log
                              (job_run_id, triggered_by, triggered_by_user_id,
                               year, month, commission_type, city_code, city_name, status, progress_pct, retry_count)
                              VALUES (@JobRunId, @TriggeredBy, @TriggeredByUserId,
                                      @Year, @Month, @CommissionType, @CityCode, @CityName, 'Pending', 0, 0)",
                            new
                            {
                                JobRunId          = jobRunId,
                                TriggeredBy       = triggeredBy,
                                TriggeredByUserId = userId,
                                Year              = year,
                                Month             = month,
                                CommissionType    = commType,
                                CityCode          = cityCode,
                                CityName          = cityName
                            });
                    }

                    if (!entriesToRetry.Any())
                    {
                        // Nothing new to insert — remaining work is either max-retry
                        // or blocked by incomplete city configuration.
                        _logger.LogWarning(
                            "No retryable automation entries were enqueued for {Year}/{Month}; remaining work is either max-retry or has incomplete city configuration.",
                            year, month);
                        return existingEntries.First().JobRunId; // return last known job id
                    }
                }
                else
                {
                    // All entries completed/already-processed — fresh re-run for the month.
                    jobRunId = GenerateJobRunId();
                    await InsertAllPendingEntriesAsync(connection, jobRunId, year, month, triggeredBy, userId);
                }
            }
            else
            {
                // Brand new run — no prior log entries for this month.
                jobRunId = GenerateJobRunId();
                await InsertAllPendingEntriesAsync(connection, jobRunId, year, month, triggeredBy, userId);
            }

            _backgroundJobClient.Enqueue<ICommissionAutomationService>(
                svc => svc.ExecuteAutomationJobAsync(jobRunId, year, month, userId));

            _logger.LogInformation(
                "Commission automation started by {User}: jobRunId={JobRunId}, {Year}/{Month}",
                triggeredBy, jobRunId, year, month);

            return jobRunId;
        }

        private static string GenerateJobRunId() => Guid.NewGuid().ToString("N")[..20];

        private async Task InsertAllPendingEntriesAsync(
            MySqlConnection connection, string jobRunId, int year, int month,
            string triggeredBy, string triggeredByUserId)
        {
            List<AutomationCityValidation> cityValidations = await LoadAutomationCityValidationsAsync(connection);
            List<AutomationCityValidation> validCities = cityValidations
                .Where(static city => city.IsValid)
                .ToList();

            foreach (AutomationCityValidation invalidCity in cityValidations.Where(static city => !city.IsValid))
            {
                _logger.LogWarning(
                    "Skipping automation enqueue for {CityCode} {CityName} because city configuration is incomplete: {Reason}",
                    invalidCity.Code,
                    invalidCity.FullName,
                    invalidCity.SkipReason);
            }

            if (!validCities.Any())
                throw new InvalidOperationException("No commission-eligible cities found in hr_city table.");

            foreach (AutomationCityValidation city in validCities)
            {
                foreach (var commType in CommissionTypes)
                {
                    await connection.ExecuteAsync(
                        @"INSERT INTO hr_commission_automation_log
                          (job_run_id, triggered_by, triggered_by_user_id,
                           year, month, commission_type, city_code, city_name, status, progress_pct, retry_count)
                          VALUES (@JobRunId, @TriggeredBy, @TriggeredByUserId,
                                  @Year, @Month, @CommissionType, @CityCode, @CityName, 'Pending', 0, 0)",
                        new
                        {
                            JobRunId           = jobRunId,
                            TriggeredBy        = triggeredBy,
                            TriggeredByUserId  = triggeredByUserId,
                            Year               = year,
                            Month              = month,
                            CommissionType     = commType,
                            CityCode           = city.Code,
                            CityName           = city.FullName
                        });
                }
            }
        }

        [AutomaticRetry(Attempts = 0)]
        [DisableConcurrentExecution(timeoutInSeconds: 1)] // fail fast if another automation job already holds the Hangfire mutex
        public async Task ExecuteAutomationJobAsync(string jobRunId, int year, int month, string userId)
        {
            _logger.LogInformation(
                "Commission automation job executing: jobRunId={JobRunId}, {Year}/{Month}",
                jobRunId, year, month);

            string advisoryLockName = BuildAutomationAdvisoryLockName(year, month);
            await using var advisoryLockConnection = _connectionFactory.CreateConnection() as MySqlConnection
                ?? throw new InvalidOperationException("Cannot create database connection.");
            await advisoryLockConnection.OpenAsync();

            bool advisoryLockAcquired = false;
            try
            {
                advisoryLockAcquired = await advisoryLockConnection.ExecuteScalarAsync<int>(
                    "SELECT GET_LOCK(@LockName, 0);",
                    new { LockName = advisoryLockName }) == 1;

                if (!advisoryLockAcquired)
                {
                    string? competingJobRunId = await FindCompetingAutomationRunIdAsync(
                        advisoryLockConnection,
                        jobRunId,
                        year,
                        month);

                    string duplicateMessage =
                        !string.IsNullOrWhiteSpace(competingJobRunId)
                            ? $"Skipped duplicate automation run because job {competingJobRunId} is already active for {year}/{month:D2}."
                            : $"Skipped duplicate automation run because advisory lock {advisoryLockName} is already held for {year}/{month:D2}.";

                    await MarkJobRunAsDuplicateAsync(advisoryLockConnection, jobRunId, duplicateMessage);

                    _logger.LogWarning(
                        "Skipping duplicate automation job {JobRunId} for {Year}/{Month}; advisory lock {LockName} is already held. Competing run: {CompetingJobRunId}",
                        jobRunId,
                        year,
                        month,
                        advisoryLockName,
                        competingJobRunId);

                    await BroadcastLogAsync(jobRunId, "WARN", "", "", "", duplicateMessage);
                    return;
                }

                // ── Load entry list once with a short-lived connection, then release it. ──
                // The long-running per-city loop below opens a fresh connection per attempt
                // so no single connection is held open for the duration of the entire job.
                List<CommissionAutomationLogEntry> entries;
                using (var loadConn = _connectionFactory.CreateConnection() as MySqlConnection
                    ?? throw new InvalidOperationException("Cannot create database connection."))
                {
                    await loadConn.OpenAsync();
                    entries = (await loadConn.QueryAsync<CommissionAutomationLogEntry>(
                        @"SELECT id AS Id, job_run_id AS JobRunId,
                                 triggered_by AS TriggeredBy, triggered_by_user_id AS TriggeredByUserId,
                                 year AS Year, month AS Month,
                                 commission_type AS CommissionType, city_code AS CityCode, city_name AS CityName,
                                 status AS Status, progress_pct AS ProgressPct, started_at AS StartedAt,
                                 completed_at AS CompletedAt, error_message AS ErrorMessage,
                                 retry_count AS RetryCount, processed_count AS ProcessedCount,
                                 total_count AS TotalCount, created_at AS CreatedAt, updated_at AS UpdatedAt
                          FROM hr_commission_automation_log
                          WHERE job_run_id = @JobRunId
                          ORDER BY id ASC",
                        new { JobRunId = jobRunId })).ToList();

                    IReadOnlyDictionary<string, AutomationCityValidation> cityValidations =
                        (await LoadAutomationCityValidationsAsync(
                            loadConn,
                            entries.Select(static entry => entry.CityCode)
                                .Where(static cityCode => !string.IsNullOrWhiteSpace(cityCode))
                                .Distinct(StringComparer.OrdinalIgnoreCase)
                                .ToList()))
                        .ToDictionary(static city => city.Code, StringComparer.OrdinalIgnoreCase);

                    await MarkInvalidCityEntriesAsSkippedAsync(loadConn, entries, cityValidations, jobRunId);
                }

                if (!entries.Any())
                {
                    _logger.LogWarning("No entries found for jobRunId={JobRunId}. Nothing to process.", jobRunId);
                    return;
                }

                var cityGroups = entries
                    .Select(e => new { e.CityCode, e.CityName })
                    .Distinct()
                    .OrderBy(c => c.CityName)
                    .ToList();

                await BroadcastLogAsync(jobRunId, "INFO", "", "", "",
                    $"Job started — {cityGroups.Count} cities × {CommissionTypes.Length} commission types ({entries.Count} tasks total). Period: {year}/{month:D2}");

                foreach (var city in cityGroups)
                {
                    foreach (var commType in CommissionTypes)
                    {
                        var entry = entries.FirstOrDefault(
                            e => e.CityCode == city.CityCode && e.CommissionType == commType);

                        if (entry == null) continue;
                        if (entry.Status == "Completed") continue;
                        if (entry.Status == "AlreadyProcessed") continue;
                        if (entry.Status == "Skipped") continue;
                        if (entry.Status == "Failed" && entry.RetryCount >= 3) continue;

                        if (SkipFinalCommissionInTestMode
                            && string.Equals(commType, "FinalCommission", StringComparison.OrdinalIgnoreCase))
                        {
                            await SkipFinalCommissionEntryAsync(entry, year, month, jobRunId, userId);
                            continue;
                        }

                        // Each commission execution opens and closes its own connection per attempt.
                        await ExecuteSingleCommissionWithRetryAsync(entry, year, month, jobRunId, userId);

                        // Refresh entry status using a fresh short-lived connection.
                        using var refreshConn = _connectionFactory.CreateConnection() as MySqlConnection
                            ?? throw new InvalidOperationException("Cannot create database connection.");
                        await refreshConn.OpenAsync();
                        var refreshed = await refreshConn.QueryFirstOrDefaultAsync<CommissionAutomationLogEntry>(
                            @"SELECT id AS Id, status AS Status, retry_count AS RetryCount,
                                     error_message AS ErrorMessage, progress_pct AS ProgressPct
                              FROM hr_commission_automation_log WHERE id = @Id",
                            new { entry.Id });

                        if (refreshed != null)
                        {
                            entry.Status = refreshed.Status;
                            entry.RetryCount = refreshed.RetryCount;
                        }
                    }
                }

                var doneCount             = entries.Count(e => e.Status == "Completed");
                var alreadyProcessedCount = entries.Count(e => e.Status == "AlreadyProcessed");
                var skippedCount          = entries.Count(e => e.Status == "Skipped");
                var noDataCount           = entries.Count(e => e.Status == "NoData");
                var failedCount           = entries.Count(e => e.Status == "Failed");
                var summaryLevel = failedCount > 0 ? "WARN" : (noDataCount > 0 || skippedCount > 0) ? "WARN" : "SUCCESS";
                await BroadcastLogAsync(jobRunId, summaryLevel, "", "", "",
                    $"Job finished — {doneCount} completed, {alreadyProcessedCount} already processed, {skippedCount} skipped, {noDataCount} no-MIS-data, {failedCount} failed out of {entries.Count} total tasks.");

                _logger.LogInformation("Commission automation job finished: jobRunId={JobRunId}", jobRunId);
            }
            finally
            {
                if (advisoryLockAcquired)
                {
                    try
                    {
                        await advisoryLockConnection.ExecuteScalarAsync<int?>(
                            "SELECT RELEASE_LOCK(@LockName);",
                            new { LockName = advisoryLockName });
                    }
                    catch (Exception ex)
                    {
                        _logger.LogWarning(
                            ex,
                            "Failed to release automation advisory lock {LockName} for {Year}/{Month}.",
                            advisoryLockName,
                            year,
                            month);
                    }
                }
            }
        }

        private async Task SkipFinalCommissionEntryAsync(
            CommissionAutomationLogEntry entry,
            int year,
            int month,
            string jobRunId,
            string userId)
        {
            using var connection = _connectionFactory.CreateConnection() as MySqlConnection
                ?? throw new InvalidOperationException("Cannot create database connection.");
            await connection.OpenAsync();

            var completedAt = DateTime.Now;
            var triggeredByName = entry.TriggeredBy;
            if (string.IsNullOrWhiteSpace(triggeredByName) && !string.IsNullOrWhiteSpace(userId))
            {
                triggeredByName = await connection.ExecuteScalarAsync<string>(
                    "SELECT UserName FROM lcs_users WHERE userID = @UserId",
                    new { UserId = userId }) ?? userId;
            }

            const string skipMessage =
                "Skipped FinalCommission because test mode is enabled and CommissionSettings:TestMode_SkipFinalCommission=true.";

            await connection.ExecuteAsync(
                @"UPDATE hr_commission_automation_log
                  SET status = 'Completed', progress_pct = 100,
                      processed_count = 0, total_count = 0,
                      started_at = COALESCE(started_at, NOW()),
                      completed_at = NOW(),
                      error_message = @ErrorMessage,
                      updated_at = NOW()
                  WHERE id = @Id",
                new { ErrorMessage = skipMessage, entry.Id });

            await _executionHistory.RecordAsync(new CommissionExecutionRecord
            {
                ExecutionSource   = "Automation",
                JobRunId          = jobRunId,
                Year              = year,
                Month             = month,
                CityCode          = entry.CityCode,
                CityName          = entry.CityName,
                CommissionType    = entry.CommissionType,
                TriggeredBy       = triggeredByName ?? entry.TriggeredBy,
                TriggeredByUserId = userId,
                Status            = "Completed",
                RowsProcessed     = 0,
                StartedAt         = completedAt,
                CompletedAt       = completedAt,
                DurationMs        = 0,
                ErrorMessage      = skipMessage
            });

            entry.Status = "Completed";
            entry.ProgressPct = 100;
            entry.ProcessedCount = 0;
            entry.TotalCount = 0;
            entry.ErrorMessage = skipMessage;

            await BroadcastAsync(jobRunId, entry.Id, "Completed", 100, skipMessage,
                entry.CityName, entry.CommissionType, entry.RetryCount, 0, 0);

            await BroadcastLogAsync(jobRunId, "WARN", entry.CommissionType, entry.CityCode, entry.CityName, skipMessage);

            _logger.LogWarning(
                "[{CommType}] City={City} skipped because test mode final-commission skipping is enabled.",
                entry.CommissionType, entry.CityCode);
        }

        private async Task ExecuteSingleCommissionWithRetryAsync(
            CommissionAutomationLogEntry entry,
            int year,
            int month,
            string jobRunId,
            string userId)
        {
            const int MaxRetries = 3;
            if (!await TryClaimCommissionEntryAsync(entry.Id))
            {
                _logger.LogInformation(
                    "[{CommType}] City={City} skipped because another worker already claimed log entry {LogId}.",
                    entry.CommissionType, entry.CityCode, entry.Id);
                return;
            }

            int attempt = entry.RetryCount;

            while (attempt < MaxRetries)
            {
                // Fresh connection per attempt — released before the next attempt or on return.
                using var connection = _connectionFactory.CreateConnection() as MySqlConnection
                    ?? throw new InvalidOperationException("Cannot create database connection.");
                await connection.OpenAsync();

                var attemptStartedAt = DateTime.Now;

                // Resolve user name — done once per attempt inside the scoped connection.
                var triggeredByName = entry.TriggeredBy;
                if (string.IsNullOrWhiteSpace(triggeredByName) && !string.IsNullOrWhiteSpace(userId))
                {
                    triggeredByName = await connection.ExecuteScalarAsync<string>(
                        "SELECT UserName FROM lcs_users WHERE userID = @UserId",
                        new { UserId = userId }) ?? userId;
                }

                await BroadcastAsync(jobRunId, entry.Id, "Running", 10, null,
                    entry.CityName, entry.CommissionType, attempt);

                await BroadcastLogAsync(jobRunId, "INFO", entry.CommissionType, entry.CityCode, entry.CityName,
                    attempt == 0
                        ? "Starting..."
                        : $"Retrying (attempt {attempt + 1}/{MaxRetries})...");

                try
                {
                    // Build live-progress callback: fires on each milestone inside the payroll service.
                    // Fire-and-forget: broadcasts SignalR update and — on first call (processed=0) —
                    // persists the total_count to the log table so page-refreshes still show the total.
                    int capturedLogId   = entry.Id;
                    string capturedJob  = jobRunId;
                    string capturedCity = entry.CityName;
                    string capturedComm = entry.CommissionType;
                    int capturedRetry   = attempt;

                    Func<int, int, Task> onProgress = async (processed, total) =>
                    {
                        try
                        {
                            // Persist total_count once (when first known)
                            if (processed == 0 && total > 0)
                            {
                                using var updConn = _connectionFactory.CreateConnection() as MySql.Data.MySqlClient.MySqlConnection;
                                await updConn!.OpenAsync();
                                await updConn.ExecuteAsync(
                                    "UPDATE hr_commission_automation_log SET total_count=@T WHERE id=@Id",
                                    new { T = total, Id = capturedLogId });
                            }

                            int pct = total > 0
                                ? Math.Clamp((int)(10 + (double)processed / total * 80), 10, 90)
                                : 10;

                            await BroadcastAsync(capturedJob, capturedLogId, "Running", pct, null,
                                capturedCity, capturedComm, capturedRetry, processed, total);
                        }
                        catch { /* never let a progress error abort the job */ }
                    };

                    var (processedCount, totalCount) = await ExecuteCommissionTypeAsync(entry.CommissionType, entry.CityCode, year, month, userId, onProgress);

                    var completedAt  = DateTime.Now;
                    var completedMsg = $"Processed on {completedAt:dd-MMM-yyyy}. \u2014 By: {userId} ({triggeredByName ?? userId})";

                    await connection.ExecuteAsync(
                        @"UPDATE hr_commission_automation_log
                          SET status = 'Completed', progress_pct = 100,
                              processed_count = @ProcessedCount, total_count = @TotalCount,
                              completed_at = NOW(), error_message = @Msg, updated_at = NOW()
                          WHERE id = @Id",
                        new { ProcessedCount = processedCount, TotalCount = totalCount, Msg = completedMsg, entry.Id });

                    // ── Record in execution history ───────────────────────────────
                    await _executionHistory.RecordAsync(new CommissionExecutionRecord
                    {
                        ExecutionSource   = "Automation",
                        JobRunId          = jobRunId,
                        Year              = year,
                        Month             = month,
                        CityCode          = entry.CityCode,
                        CityName          = entry.CityName,
                        CommissionType    = entry.CommissionType,
                        TriggeredBy       = triggeredByName ?? entry.TriggeredBy,
                        TriggeredByUserId = userId,
                        Status            = "Completed",
                        RowsProcessed     = processedCount,
                        StartedAt         = attemptStartedAt,
                        CompletedAt       = completedAt,
                        DurationMs        = (int)(completedAt - attemptStartedAt).TotalMilliseconds
                    });

                    await BroadcastAsync(jobRunId, entry.Id, "Completed", 100, completedMsg,
                        entry.CityName, entry.CommissionType, attempt, processedCount, totalCount);

                    await BroadcastLogAsync(jobRunId, "SUCCESS", entry.CommissionType, entry.CityCode, entry.CityName,
                        processedCount > 0
                            ? $"Completed successfully — {processedCount:N0} rows processed."
                            : "Completed successfully.");

                    _logger.LogInformation(
                        "[{CommType}] City={City} completed successfully.",
                        entry.CommissionType, entry.CityCode);
                    return;
                }
                catch (Exception ex)
                {
                    bool isCancellation = ex is OperationCanceledException;
                    var errorMsg = ex.Message.Length > 500 ? ex.Message[..500] : ex.Message;

                    if (errorMsg.StartsWith("Already Processed on ", StringComparison.OrdinalIgnoreCase))
                    {
                        var apCompletedAt = DateTime.Now;
                        await connection.ExecuteAsync(
                            @"UPDATE hr_commission_automation_log
                              SET status = 'AlreadyProcessed', progress_pct = 100,
                                  error_message = @ErrorMessage, completed_at = NOW(), updated_at = NOW()
                              WHERE id = @Id",
                            new { ErrorMessage = errorMsg, entry.Id });

                        await _executionHistory.RecordAsync(new CommissionExecutionRecord
                        {
                            ExecutionSource   = "Automation",
                            JobRunId          = jobRunId,
                            Year              = year,
                            Month             = month,
                            CityCode          = entry.CityCode,
                            CityName          = entry.CityName,
                            CommissionType    = entry.CommissionType,
                            TriggeredBy       = triggeredByName ?? entry.TriggeredBy,
                            TriggeredByUserId = userId,
                            Status            = "AlreadyProcessed",
                            RowsProcessed     = 0,
                            StartedAt         = attemptStartedAt,
                            CompletedAt       = apCompletedAt,
                            DurationMs        = (int)(apCompletedAt - attemptStartedAt).TotalMilliseconds,
                            ErrorMessage      = errorMsg
                        });

                        await BroadcastAsync(jobRunId, entry.Id, "AlreadyProcessed", 100, errorMsg,
                            entry.CityName, entry.CommissionType, attempt);

                        await BroadcastLogAsync(jobRunId, "WARN", entry.CommissionType, entry.CityCode, entry.CityName,
                            errorMsg);

                        _logger.LogInformation(
                            "[{CommType}] City={City} skipped — {Msg}",
                            entry.CommissionType, entry.CityCode, errorMsg);
                        return;
                    }

                    // FinalCommission returned 0 rows — MIS source tables have no data.
                    if (errorMsg.StartsWith("NoData:", StringComparison.OrdinalIgnoreCase))
                    {
                        var noDataMsg = errorMsg.Length > 7 ? errorMsg[7..].Trim() : "No MIS incentive data for this city/period.";
                        var ndCompletedAt = DateTime.Now;
                        await connection.ExecuteAsync(
                            @"UPDATE hr_commission_automation_log
                              SET status = 'NoData', progress_pct = 0, retry_count = 0,
                                  error_message = @ErrorMessage, completed_at = NOW(), updated_at = NOW()
                              WHERE id = @Id",
                            new { ErrorMessage = noDataMsg, entry.Id });

                        await _executionHistory.RecordAsync(new CommissionExecutionRecord
                        {
                            ExecutionSource   = "Automation",
                            JobRunId          = jobRunId,
                            Year              = year,
                            Month             = month,
                            CityCode          = entry.CityCode,
                            CityName          = entry.CityName,
                            CommissionType    = entry.CommissionType,
                            TriggeredBy       = triggeredByName ?? entry.TriggeredBy,
                            TriggeredByUserId = userId,
                            Status            = "NoData",
                            RowsProcessed     = 0,
                            StartedAt         = attemptStartedAt,
                            CompletedAt       = ndCompletedAt,
                            DurationMs        = (int)(ndCompletedAt - attemptStartedAt).TotalMilliseconds,
                            ErrorMessage      = noDataMsg
                        });

                        await BroadcastAsync(jobRunId, entry.Id, "NoData", 0, noDataMsg,
                            entry.CityName, entry.CommissionType, attempt);

                        await BroadcastLogAsync(jobRunId, "WARN", entry.CommissionType, entry.CityCode, entry.CityName,
                            $"No MIS data — {noDataMsg} Re-run automation after MIS source data is uploaded.");

                        _logger.LogInformation(
                            "[{CommType}] City={City} — no MIS data, marked NoData. Will retry on next automation run.",
                            entry.CommissionType, entry.CityCode);
                        return;
                    }

                    attempt++;

                    if (isCancellation)
                    {
                        _logger.LogError(ex,
                            "[{CommType}] City={City} cancelled or timed out (attempt {Attempt}/{Max}): {Error}",
                            entry.CommissionType, entry.CityCode, attempt, MaxRetries, errorMsg);
                    }
                    else
                    {
                        _logger.LogWarning(ex,
                            "[{CommType}] City={City} failed (attempt {Attempt}/{Max}): {Error}",
                            entry.CommissionType, entry.CityCode, attempt, MaxRetries, errorMsg);
                    }

                    bool shouldRetry = attempt < MaxRetries && IsRetryableCommissionFailure(ex);

                    if (shouldRetry)
                    {
                        var delaySec = attempt == 1 ? 5 : 15;
                        await connection.ExecuteAsync(
                            @"UPDATE hr_commission_automation_log
                              SET status = 'Running', retry_count = @RetryCount,
                                  error_message = @ErrorMessage, updated_at = NOW()
                              WHERE id = @Id",
                            new
                            {
                                RetryCount = attempt,
                                ErrorMessage = $"Attempt {attempt}/{MaxRetries}: {errorMsg}",
                                entry.Id
                            });

                        // Record each failed attempt so audit trail shows the failure
                        await _executionHistory.RecordAsync(new CommissionExecutionRecord
                        {
                            ExecutionSource   = "Automation",
                            JobRunId          = jobRunId,
                            Year              = year,
                            Month             = month,
                            CityCode          = entry.CityCode,
                            CityName          = entry.CityName,
                            CommissionType    = entry.CommissionType,
                            TriggeredBy       = triggeredByName ?? entry.TriggeredBy,
                            TriggeredByUserId = userId,
                            Status            = "Failed",
                            RowsProcessed     = 0,
                            StartedAt         = attemptStartedAt,
                            CompletedAt       = DateTime.Now,
                            DurationMs        = (int)(DateTime.Now - attemptStartedAt).TotalMilliseconds,
                            ErrorMessage      = $"Attempt {attempt}/{MaxRetries}: {errorMsg}"
                        });

                        await BroadcastLogAsync(jobRunId, "WARN", entry.CommissionType, entry.CityCode, entry.CityName,
                            $"Attempt {attempt}/{MaxRetries} failed — retrying in {delaySec}s. Error: {errorMsg}");

                        // Back-off for transient lock-contention failures: 5 s, 15 s
                        await Task.Delay(TimeSpan.FromSeconds(delaySec));
                    }
                    else
                    {
                        var failedAt = DateTime.Now;
                        await connection.ExecuteAsync(
                            @"UPDATE hr_commission_automation_log
                              SET status = 'Failed', retry_count = @RetryCount,
                                  error_message = @ErrorMessage, completed_at = NOW(), updated_at = NOW()
                              WHERE id = @Id",
                            new { RetryCount = attempt, ErrorMessage = errorMsg, entry.Id });

                        await _executionHistory.RecordAsync(new CommissionExecutionRecord
                        {
                            ExecutionSource   = "Automation",
                            JobRunId          = jobRunId,
                            Year              = year,
                            Month             = month,
                            CityCode          = entry.CityCode,
                            CityName          = entry.CityName,
                            CommissionType    = entry.CommissionType,
                            TriggeredBy       = triggeredByName ?? entry.TriggeredBy,
                            TriggeredByUserId = userId,
                            Status            = "Failed",
                            RowsProcessed     = 0,
                            StartedAt         = attemptStartedAt,
                            CompletedAt       = failedAt,
                            DurationMs        = (int)(failedAt - attemptStartedAt).TotalMilliseconds,
                            ErrorMessage      = $"Permanently failed after {attempt} attempt(s): {errorMsg}"
                        });

                        await BroadcastAsync(jobRunId, entry.Id, "Failed", 0, errorMsg,
                            entry.CityName, entry.CommissionType, attempt);

                        await BroadcastLogAsync(jobRunId, "ERROR", entry.CommissionType, entry.CityCode, entry.CityName,
                            $"PERMANENTLY FAILED after {attempt} attempt(s) — {errorMsg}");

                        _logger.LogError(
                            "[{CommType}] City={City} permanently failed after {Attempts} attempt(s).",
                            entry.CommissionType, entry.CityCode, attempt);
                        return; // Continue pipeline — never abort
                    }
                }
            }
        }

        private async Task<bool> TryClaimCommissionEntryAsync(int logId)
        {
            using var connection = _connectionFactory.CreateConnection() as MySqlConnection
                ?? throw new InvalidOperationException("Cannot create database connection.");
            await connection.OpenAsync();

            int affectedRows = await connection.ExecuteAsync(
                @"UPDATE hr_commission_automation_log
                  SET status = 'Running', progress_pct = 10,
                      started_at = COALESCE(started_at, NOW()), updated_at = NOW()
                  WHERE id = @Id
                    AND status IN ('Pending', 'Failed')",
                new { Id = logId });

            return affectedRows > 0;
        }

        private static async Task<string?> FindCompetingAutomationRunIdAsync(
            MySqlConnection connection,
            string jobRunId,
            int year,
            int month)
        {
            return await connection.QueryFirstOrDefaultAsync<string>(
                $@"SELECT job_run_id
                   FROM hr_commission_automation_log
                   WHERE year = @Year
                     AND month = @Month
                     AND job_run_id <> @JobRunId
                     AND (
                         status = 'Running'
                         OR (
                             status = 'Pending'
                             AND updated_at >= DATE_SUB(NOW(), INTERVAL {ActiveAutomationPendingWindowHours} HOUR)
                         )
                     )
                   ORDER BY updated_at DESC
                   LIMIT 1;",
                new
                {
                    Year = year,
                    Month = month,
                    JobRunId = jobRunId
                });
        }

        private static string BuildAutomationAdvisoryLockName(int year, int month)
        {
            return $"commission_automation_{year}_{month:D2}";
        }

        private async Task<List<AutomationCityValidation>> LoadAutomationCityValidationsAsync(
            MySqlConnection connection,
            IReadOnlyCollection<string>? cityCodes = null)
        {
            bool filterByCodes = cityCodes != null && cityCodes.Count > 0;
            string sql = filterByCodes
                ? @"SELECT
                        c.Code,
                        c.FullName,
                        c.station_id AS StationId,
                        CASE WHEN c.station_id IS NOT NULL AND c.station_id <> '' THEN 1 ELSE 0 END AS HasStationId,
                        CASE WHEN EXISTS (
                            SELECT 1
                            FROM lcs_setup.locations l
                            WHERE l.BILLINGCITYID = c.station_id
                        ) THEN 1 ELSE 0 END AS HasLocationDefinition,
                        CASE WHEN EXISTS (
                            SELECT 1
                            FROM lcs_setup.locations l
                            INNER JOIN lcs_hr.hr_locationmapping lm
                                ON lm.GlLocationId = l.LocationID
                               AND lm.BStationId IS NOT NULL
                            WHERE l.BILLINGCITYID = c.station_id
                        ) THEN 1 ELSE 0 END AS HasStationMapping
                    FROM hr_city c
                    WHERE c.Code IN @Codes
                    ORDER BY c.FullName ASC;"
                : @"SELECT
                        c.Code,
                        c.FullName,
                        c.station_id AS StationId,
                        CASE WHEN c.station_id IS NOT NULL AND c.station_id <> '' THEN 1 ELSE 0 END AS HasStationId,
                        CASE WHEN EXISTS (
                            SELECT 1
                            FROM lcs_setup.locations l
                            WHERE l.BILLINGCITYID = c.station_id
                        ) THEN 1 ELSE 0 END AS HasLocationDefinition,
                        CASE WHEN EXISTS (
                            SELECT 1
                            FROM lcs_setup.locations l
                            INNER JOIN lcs_hr.hr_locationmapping lm
                                ON lm.GlLocationId = l.LocationID
                               AND lm.BStationId IS NOT NULL
                            WHERE l.BILLINGCITYID = c.station_id
                        ) THEN 1 ELSE 0 END AS HasStationMapping
                    FROM hr_city c
                    ORDER BY c.FullName ASC;";

            List<AutomationCityValidation> rows = filterByCodes
                ? (await connection.QueryAsync<AutomationCityValidation>(
                    sql,
                    new { Codes = cityCodes!.ToArray() })).ToList()
                : (await connection.QueryAsync<AutomationCityValidation>(sql)).ToList();

            foreach (AutomationCityValidation city in rows)
            {
                city.SkipReason = BuildAutomationCitySkipReason(city);
            }

            if (filterByCodes)
            {
                foreach (string missingCode in cityCodes!.Except(rows.Select(static city => city.Code), StringComparer.OrdinalIgnoreCase))
                {
                    rows.Add(new AutomationCityValidation
                    {
                        Code = missingCode,
                        FullName = missingCode,
                        SkipReason = "Skipped because hr_city has no matching configuration row for this city code."
                    });
                }
            }

            return rows;
        }

        private async Task MarkInvalidCityEntriesAsSkippedAsync(
            MySqlConnection connection,
            IReadOnlyCollection<CommissionAutomationLogEntry> entries,
            IReadOnlyDictionary<string, AutomationCityValidation> cityValidations,
            string jobRunId)
        {
            foreach (var city in entries
                .Select(static entry => new { entry.CityCode, entry.CityName })
                .Distinct())
            {
                if (string.IsNullOrWhiteSpace(city.CityCode))
                {
                    continue;
                }

                if (cityValidations.TryGetValue(city.CityCode, out AutomationCityValidation? cityValidation)
                    && cityValidation.IsValid)
                {
                    continue;
                }

                string skipReason = cityValidations.TryGetValue(city.CityCode, out cityValidation)
                    ? cityValidation.SkipReason
                    : "Skipped because city configuration could not be validated.";

                int updatedRows = await connection.ExecuteAsync(
                    @"UPDATE hr_commission_automation_log
                      SET status = 'Skipped',
                          progress_pct = 0,
                          retry_count = 0,
                          error_message = @Message,
                          completed_at = NOW(),
                          updated_at = NOW()
                      WHERE job_run_id = @JobRunId
                        AND city_code = @CityCode
                        AND status IN ('Pending', 'Failed', 'Running');",
                    new
                    {
                        JobRunId = jobRunId,
                        CityCode = city.CityCode,
                        Message = skipReason
                    });

                if (updatedRows == 0)
                {
                    continue;
                }

                foreach (CommissionAutomationLogEntry entry in entries.Where(entry =>
                    string.Equals(entry.CityCode, city.CityCode, StringComparison.OrdinalIgnoreCase)
                    && entry.Status is "Pending" or "Failed" or "Running"))
                {
                    entry.Status = "Skipped";
                    entry.RetryCount = 0;
                    entry.ErrorMessage = skipReason;
                }

                _logger.LogWarning(
                    "Skipping automation city {CityCode} {CityName}: {Reason}",
                    city.CityCode,
                    city.CityName,
                    skipReason);

                await BroadcastLogAsync(
                    jobRunId,
                    "WARN",
                    "",
                    city.CityCode,
                    city.CityName,
                    skipReason);
            }
        }

        private static string BuildAutomationCitySkipReason(AutomationCityValidation city)
        {
            if (!city.HasStationId)
            {
                return "Skipped because hr_city.station_id is not configured for this city.";
            }

            if (!city.HasLocationDefinition)
            {
                return $"Skipped because lcs_setup.locations has no BILLINGCITYID mapping for station_id {city.StationId}.";
            }

            if (!city.HasStationMapping)
            {
                return $"Skipped because hr_locationmapping has no BStationId mapping for station_id {city.StationId}.";
            }

            return string.Empty;
        }

        private static async Task MarkJobRunAsDuplicateAsync(
            MySqlConnection connection,
            string jobRunId,
            string message)
        {
            await connection.ExecuteAsync(
                @"UPDATE hr_commission_automation_log
                  SET status = 'Failed',
                      progress_pct = 0,
                      error_message = @Message,
                      completed_at = NOW(),
                      updated_at = NOW()
                  WHERE job_run_id = @JobRunId
                    AND status IN ('Pending', 'Running');",
                new
                {
                    JobRunId = jobRunId,
                    Message = message
                });
        }

        private static bool IsRetryableCommissionFailure(Exception ex)
        {
            for (Exception? current = ex; current != null; current = current.InnerException)
            {
                string message = current.Message ?? string.Empty;
                if (message.Contains("Lock wait timeout", StringComparison.OrdinalIgnoreCase)
                    || message.Contains("Deadlock found", StringComparison.OrdinalIgnoreCase)
                    || message.Contains("Connection must be valid and open to rollback transaction", StringComparison.OrdinalIgnoreCase))
                {
                    return true;
                }
            }

            return false;
        }

        private async Task<(int processedCount, int totalCount)> ExecuteCommissionTypeAsync(
            string commissionType, string cityCode, int year, int month, string userId,
            Func<int, int, Task>? onProgress = null)
        {
            switch (commissionType)
            {
                case "CashCommission":
                {
                    var model = new CashCommissionViewModel
                    {
                        Year = year, Month = month, CityCode = cityCode, BillingStatus = true
                    };
                    var result = await _payrollService.ProcessCashCommissionAsync(model, userId, onProgress);
                    if (!result.Success)
                        throw new InvalidOperationException(result.Message);
                    return (result.CashRowsInserted + result.VasRowsInserted,
                            result.CashSourceRowsRetrieved + result.VasSourceRowsRetrieved);
                }
                case "CodCommission":
                {
                    var model = new CodCommissionViewModel
                    {
                        Year = year, Month = month, CityCode = cityCode
                    };
                    var result = await _payrollService.ProcessCodCommissionAsync(model, userId, onProgress);
                    if (!result.Success)
                        throw new InvalidOperationException(result.Message);
                    int processed = result.ConsignmentRowsInserted + result.ActivityRowsInserted
                                  + result.ReturnShipmentRowsInserted + result.CommissionRowsInserted;
                    return (processed, processed); // total = processed for single-transaction types
                }
                case "OverLandCommission":
                {
                    var model = new OverLandCommissionViewModel
                    {
                        Year = year, Month = month, CityCode = cityCode,
                        BillingStatus = true, AttendanceStatus = true
                    };
                    var result = await _payrollService.ProcessOverLandCommissionAsync(model, userId, onProgress);
                    if (!result.Success)
                        throw new InvalidOperationException(result.Message);
                    return (result.OleRowsInserted + result.RbiRowsInserted + result.ProcessRowsInserted,
                            result.OleRowsInserted + result.RbiRowsInserted + result.ProcessRowsInserted);
                }
                case "ReturnCodCommission":
                {
                    var model = new ReturnCodCommissionViewModel
                    {
                        Year = year, Month = month, CityCode = cityCode, BillingStatus = true
                    };
                    var result = await _payrollService.ProcessReturnCodCommissionAsync(model, userId, onProgress);
                    if (!result.Success)
                        throw new InvalidOperationException(result.Message);
                    int processed = result.ConsignmentRowsInserted + result.CommissionRowsInserted
                                  + result.ProcessRowsInserted;
                    return (processed, result.SourceRowsRetrieved);
                }
                case "CommissionProcess":
                {
                    var model = new CommissionProcessViewModel
                    {
                        Year = year, Month = month, CityCode = cityCode,
                        BillingStatusConfirmed = true,
                        AttendanceStatusConfirmed = true,
                        AllCommissionTypesConfirmed = true
                    };
                    var (success, message) = await _payrollService.ProcessCommissionAsync(model, userId);
                    if (!success)
                        throw new InvalidOperationException(message);
                    return (0, 0);
                }
                case "FinalCommission":
                {
                    var model = new FinalCommissionProcessViewModel
                    {
                        Year = year, Month = month, CityCode = cityCode
                    };
                    var result = await _payrollService.ProcessFinalCommissionAsync(model, userId, onProgress);
                    if (!result.Success)
                        throw new InvalidOperationException(result.Message);
                    // 0 rows = MIS source tables have no data for this city/period.
                    // Not an error — mirrors old project's empty else {} (lines 186-188).
                    // Signal "NoData:" so the automation layer can set a distinct status
                    // instead of "Completed", keeping city out of the done-count.
                    if (result.ProcessedCount == 0)
                        throw new InvalidOperationException("NoData: " + result.Message);
                    return (result.ProcessedCount, result.ProcessedCount);
                }
                default:
                    throw new ArgumentException($"Unknown commission type: {commissionType}");
            }
        }

        private async Task BroadcastAsync(
            string jobRunId, int logId, string status, int progressPct,
            string? errorMessage, string cityName, string commissionType, int retryCount,
            int processedCount = 0, int totalCount = 0)
        {
            try
            {
                var update = new AutomationProgressUpdate
                {
                    LogId = logId,
                    Status = status,
                    ProgressPct = progressPct,
                    ErrorMessage = errorMessage,
                    CityName = cityName,
                    CommissionType = commissionType,
                    RetryCount = retryCount,
                    ProcessedCount = processedCount,
                    TotalCount = totalCount
                };
                await _hubContext.Clients.Group(jobRunId).ProgressUpdate(update);
            }
            catch (Exception ex)
            {
                // SignalR failure must never fail the commission processing
                _logger.LogWarning(ex, "SignalR broadcast failed for logId={LogId}. Continuing.", logId);
            }
        }

        private async Task BroadcastLogAsync(
            string jobRunId, string level, string commissionType, string cityCode,
            string cityName, string message)
        {
            try
            {
                await _hubContext.Clients.Group(jobRunId).LogEntry(new CommissionLogEntry
                {
                    Ts    = DateTime.Now.ToString("HH:mm:ss"),
                    Level = level,
                    Comm  = commissionType,
                    City  = string.IsNullOrEmpty(cityName) ? "" : $"{cityName} ({cityCode})",
                    Msg   = message
                });
            }
            catch (Exception ex)
            {
                _logger.LogWarning(
                    ex,
                    "SignalR commission log broadcast failed for jobRunId={JobRunId}, commissionType={CommissionType}, cityCode={CityCode}.",
                    jobRunId,
                    commissionType,
                    cityCode);
            }
        }

        // ─── Pre-flight base-data validation ─────────────────────────────────────────
        // Date range: 21st of previous month → 20th of current month  (matches commission period)

        public async Task<CommissionBaseDataValidationResult> ValidateBaseDataAsync(int year, int month)
        {
            var requiredFrom = new DateTime(year, month, 21).AddMonths(-1);
            var requiredTo   = new DateTime(year, month, 20);

            // Each entry represents one source table that must have data in the commission window.
            // COD and ReturnCOD both read lcs_db.arival via Central_OPS — listed separately so
            // the user can see per-commission status clearly.
            var checks = new List<CommissionTableCheckResult>
            {
                new() { CommissionType = "CashCommission",       Label = "Cash Commission — Billing Details",          TableName = "lcs_billing.billing_details",          ConnectionName = "LHR_Billing",  DateField = "BILLING_DATE" },
                new() { CommissionType = "CashCommission",       Label = "Cash Commission — Retail COD Bookings",      TableName = "lcs.rms_cod_booking",                  ConnectionName = "LHR_Billing",  DateField = "Book_date"    },
                new() { CommissionType = "CodCommission",        Label = "COD Commission — Arrivals",                  TableName = "lcs_db.arival",                        ConnectionName = "Central_OPS",  DateField = "COUR_DATE"    },
                new() { CommissionType = "OverLandCommission",   Label = "OverLand Commission — Billing Details",      TableName = "lcs_billing_download.billing_details", ConnectionName = "MIS",          DateField = "billing_date" },
                new() { CommissionType = "ReturnCodCommission",  Label = "Return COD Commission — Arrivals",           TableName = "lcs_db.arival",                        ConnectionName = "Central_OPS",  DateField = "COUR_DATE"    },
            };

            // Run all checks in parallel for speed
            await Task.WhenAll(checks.Select(c => CheckSourceTableAsync(c, requiredFrom, requiredTo)));

            return new CommissionBaseDataValidationResult
            {
                IsValid      = checks.All(c => c.ConnectionAvailable && c.HasData),
                Year         = year,
                Month        = month,
                RequiredFrom = requiredFrom,
                RequiredTo   = requiredTo,
                TableChecks  = checks
            };
        }

        private async Task CheckSourceTableAsync(
            CommissionTableCheckResult check, DateTime from, DateTime to)
        {
            var connStr = _configuration.GetConnectionString(check.ConnectionName);
            if (string.IsNullOrWhiteSpace(connStr))
            {
                check.ConnectionAvailable = false;
                check.ConnectionError     = $"Connection string '{check.ConnectionName}' is not configured in appsettings.";
                return;
            }

            try
            {
                using var conn = new MySqlConnection(connStr);
                await conn.OpenAsync();
                check.ConnectionAvailable = true;

                var count = await conn.QueryFirstAsync<long>(
                    $"SELECT COUNT(*) FROM (SELECT 1 FROM {check.TableName} WHERE {check.DateField} BETWEEN @From AND @To LIMIT 1) AS _chk",
                    new { From = from, To = to },
                    commandTimeout: 120);

                check.RowCount = count;
                check.HasData  = count > 0;
            }
            catch (Exception ex)
            {
                check.ConnectionAvailable = false;
                check.ConnectionError     = ex.Message.Length > 250 ? ex.Message[..250] : ex.Message;
                _logger.LogWarning("Pre-flight check failed for {Table} on {Conn}: {Error}",
                    check.TableName, check.ConnectionName, check.ConnectionError);
            }
        }

        // ─────────────────────────────────────────────────────────────────────────────

        public async Task<CommissionAutomationDashboardViewModel> GetDashboardAsync(int year, int month)
        {
            using var connection = _connectionFactory.CreateConnection() as MySqlConnection
                ?? throw new InvalidOperationException("Cannot create database connection.");
            await connection.OpenAsync();

            var entries = (await connection.QueryAsync<CommissionAutomationLogEntry>(
                @"SELECT id AS Id, job_run_id AS JobRunId,
                         triggered_by AS TriggeredBy, triggered_by_user_id AS TriggeredByUserId,
                         year AS Year, month AS Month,
                         commission_type AS CommissionType, city_code AS CityCode, city_name AS CityName,
                         status AS Status, progress_pct AS ProgressPct, started_at AS StartedAt,
                         completed_at AS CompletedAt, error_message AS ErrorMessage,
                         retry_count AS RetryCount, processed_count AS ProcessedCount,
                         total_count AS TotalCount, created_at AS CreatedAt, updated_at AS UpdatedAt
                  FROM hr_commission_automation_log
                  WHERE year = @Year AND month = @Month
                  ORDER BY city_name ASC, id ASC",
                new { Year = year, Month = month })).ToList();

            // Fetch zone name for each city that appears in the log entries
            var cityCodes = entries.Select(e => e.CityCode).Distinct().ToList();
            var cityZones = new Dictionary<string, string>();
            if (cityCodes.Any())
            {
                var zoneRows = await connection.QueryAsync<(string CityCode, string ZoneName)>(
                    @"SELECT c.Code AS CityCode, COALESCE(z.FullName, 'N/A') AS ZoneName
                      FROM hr_city c
                      LEFT JOIN hr_regionalzones z ON z.Code = c.RZoneCode
                      WHERE c.Code IN @Codes",
                    new { Codes = cityCodes });

                foreach (var row in zoneRows)
                    cityZones[row.CityCode] = row.ZoneName;
            }

            var currentYear = DateTime.Now.Year;

            return new CommissionAutomationDashboardViewModel
            {
                Year = year,
                Month = month,
                JobRunId = entries.FirstOrDefault()?.JobRunId,
                Entries = entries,
                IsRunning = entries.Any(e => e.Status == "Running"),
                AvailableYears = Enumerable.Range(currentYear - 2, 4).ToList(),
                CityZones = cityZones
            };
        }

        // ─── Commission History Reconciliation ────────────────────────────────────────
        // Merges hr_commission_automation_log (ALL historical entries) with evidence from
        // 6 actual output tables. Each CommissionHistoryEntry carries:
        //   • DerivedStatus   — final reconciled state (latest log + table evidence)
        //   • LogEntry        — the most-recent log row for this city×commType
        //   • AllLogEntries   — every log row ever written (full audit trail, newest first)
        //   • TriggeredByUserName / EvidenceUserName — resolved from lcs_users
        public async Task<CommissionHistoryViewModel> GetReconciledHistoryAsync(int year, int month)
        {
            using var connection = _connectionFactory.CreateConnection() as MySqlConnection
                ?? throw new InvalidOperationException("Cannot create database connection.");
            await connection.OpenAsync();

            await EnsureLogTableSchemaAsync(connection);

            // ── 1. ALL automation log entries for the period (not deduplicated) ───────
            var logEntries = (await connection.QueryAsync<CommissionAutomationLogEntry>(
                @"SELECT id AS Id, job_run_id AS JobRunId,
                         triggered_by AS TriggeredBy, triggered_by_user_id AS TriggeredByUserId,
                         year AS Year, month AS Month,
                         commission_type AS CommissionType, city_code AS CityCode, city_name AS CityName,
                         status AS Status, progress_pct AS ProgressPct, started_at AS StartedAt,
                         completed_at AS CompletedAt, error_message AS ErrorMessage,
                         retry_count AS RetryCount, processed_count AS ProcessedCount,
                         total_count AS TotalCount, created_at AS CreatedAt, updated_at AS UpdatedAt
                  FROM hr_commission_automation_log
                  WHERE year = @Year AND month = @Month
                  ORDER BY id ASC",
                new { Year = year, Month = month })).ToList();

            // ── 1b. Execution history (all sources: Automation + Manual) ─────────────
            var executionRecords = await _executionHistory.GetByMonthAsync(year, month);
            var executionsByKey = executionRecords
                .GroupBy(e => (e.CityCode, e.CommissionType))
                .ToDictionary(
                    g => g.Key,
                    g => g.OrderByDescending(e => e.Id).ToList());

            // ── 2. Commission period date range ───────────────────────────────────────
            var fromDate = new DateTime(year, month, 21).AddMonths(-1);
            var toDate   = new DateTime(year, month, 20);

            // ── 3. Bulk evidence queries against actual output tables ─────────────────
            var evidence       = new List<CommissionTableEvidence>();
            var evidenceErrors = new Dictionary<string, string>();

            async Task RunEvidenceQueryAsync(string commType, string sql, object param, int timeout = 60)
            {
                try
                {
                    var rows = await connection.QueryAsync<CommissionTableEvidence>(sql, param, commandTimeout: timeout);
                    foreach (var r in rows) r.CommissionType = commType;
                    evidence.AddRange(rows);
                }
                catch (Exception ex)
                {
                    var msg = ex.Message.Length > 200 ? ex.Message[..200] : ex.Message;
                    evidenceErrors[commType] = msg;
                    _logger.LogWarning("History evidence query failed for {CommType} ({Year}/{Month}): {Err}",
                        commType, year, month, msg);
                }
            }

            await RunEvidenceQueryAsync("CodCommission",
                $@"SELECT City AS CityCode, '' AS CommissionType,
                         COUNT(*) AS RowCount, MAX(CreatedDate) AS ProcessedAt,
                         MAX(CAST(CreatedBy AS CHAR)) AS ProcessedByUserId
                  FROM {CodCommissionTable}
                  WHERE Year = @Year AND Month = @Month
                  GROUP BY City",
                new { Year = year, Month = month });

            await RunEvidenceQueryAsync("OverLandCommission",
                $@"SELECT hc.Code AS CityCode, '' AS CommissionType,
                         COUNT(*) AS RowCount, MAX(p.CreatedDate) AS ProcessedAt,
                         MAX(CAST(p.CreatedBy AS CHAR)) AS ProcessedByUserId
                  FROM {OleCommissionProcessTable} p
                  INNER JOIN hr_locationmapping lm ON lm.GlLocationId = p.GlLocationId
                  INNER JOIN hr_city hc ON hc.station_id = lm.BStationId
                  WHERE p.Year = @Year AND p.Month = @Month
                    AND hc.Code IS NOT NULL AND hc.Code <> ''
                  GROUP BY hc.Code",
                new { Year = year, Month = month });

            await RunEvidenceQueryAsync("ReturnCodCommission",
                $@"SELECT hc.Code AS CityCode, '' AS CommissionType,
                         COUNT(*) AS RowCount, MAX(p.CreatedDate) AS ProcessedAt,
                         MAX(CAST(p.CreatedBy AS CHAR)) AS ProcessedByUserId
                  FROM {CodReturnCommissionProcessTable} p
                  INNER JOIN hr_locationmapping lm ON lm.GlLocationId = p.GlLocationId
                  INNER JOIN hr_city hc ON hc.station_id = lm.BStationId
                  WHERE p.Year = @Year AND p.Month = @Month
                    AND hc.Code IS NOT NULL AND hc.Code <> ''
                  GROUP BY hc.Code",
                new { Year = year, Month = month });

            await RunEvidenceQueryAsync("CommissionProcess",
                $@"SELECT citycode AS CityCode, '' AS CommissionType,
                         COUNT(*) AS RowCount, MAX(CreatedDate) AS ProcessedAt,
                         MAX(CAST(CreatedBy AS CHAR)) AS ProcessedByUserId
                  FROM {CommissionProcessTable}
                  WHERE year = @Year AND month = @Month
                  GROUP BY citycode",
                new { Year = year, Month = month });

            await RunEvidenceQueryAsync("FinalCommission",
                @"SELECT city AS CityCode, '' AS CommissionType,
                         COUNT(*) AS RowCount, MAX(created_at) AS ProcessedAt,
                         MAX(userId) AS ProcessedByUserId
                  FROM is_final_commission_process
                  WHERE year = @Year AND month = @Month
                  GROUP BY city",
                new { Year = year, Month = month });

            await RunEvidenceQueryAsync("CashCommission",
                $@"SELECT hc.Code AS CityCode, '' AS CommissionType,
                         COUNT(*) AS RowCount, MAX(c.CreatedDate) AS ProcessedAt,
                         NULL AS ProcessedByUserId
                  FROM {CashConsignmentsTable} c
                  INNER JOIN hr_locationmapping lm ON lm.BStationId = c.Station_id
                  INNER JOIN hr_city hc ON hc.station_id = lm.BStationId
                  WHERE c.billing_date BETWEEN @FromDate AND @ToDate
                    AND hc.Code IS NOT NULL AND hc.Code <> ''
                  GROUP BY hc.Code",
                new { FromDate = fromDate, ToDate = toDate },
                timeout: 120);

            // ── 4. Batch resolve user names from lcs_users ────────────────────────────
            // Collect every distinct user ID referenced across log rows + evidence rows
            var allUserIds = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
            foreach (var le in logEntries)
            {
                if (!string.IsNullOrWhiteSpace(le.TriggeredByUserId)) allUserIds.Add(le.TriggeredByUserId);
            }
            foreach (var ev in evidence)
            {
                if (!string.IsNullOrWhiteSpace(ev.ProcessedByUserId)) allUserIds.Add(ev.ProcessedByUserId);
            }
            foreach (var er in executionRecords)
            {
                if (!string.IsNullOrWhiteSpace(er.TriggeredByUserId)) allUserIds.Add(er.TriggeredByUserId);
            }

            var userNameMap = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
            if (allUserIds.Any())
            {
                // Filter to valid integers (lcs_users.userID is an int)
                var validIds = allUserIds
                    .Where(id => int.TryParse(id, out _))
                    .Select(id => int.Parse(id))
                    .ToList();

                if (validIds.Any())
                {
                    var userRows = await connection.QueryAsync<(int UserId, string UserName)>(
                        "SELECT userID AS UserId, UserName FROM lcs_users WHERE userID IN @Ids",
                        new { Ids = validIds });
                    foreach (var row in userRows)
                        userNameMap[row.UserId.ToString()] = row.UserName;
                }
            }

            // ── 5. Build per-city×commType lookup structures ──────────────────────────
            // Keep ALL log entries grouped (for audit trail) — newest entry first
            var logsByKey = logEntries
                .GroupBy(e => (e.CityCode, e.CommissionType))
                .ToDictionary(
                    g => g.Key,
                    g => g.OrderByDescending(e => e.Id).ToList());

            var evidenceLookup = evidence
                .GroupBy(e => (e.CityCode, e.CommissionType))
                .ToDictionary(g => g.Key, g => g.First());

            // ── 6. Collect all unique city codes ──────────────────────────────────────
            var allCityCodes = logEntries.Select(e => e.CityCode)
                .Union(evidence.Select(e => e.CityCode))
                .Distinct()
                .Where(c => !string.IsNullOrWhiteSpace(c))
                .ToList();

            // ── 7. City name lookup ───────────────────────────────────────────────────
            var cityNameLookup = logEntries
                .Select(e => new { e.CityCode, e.CityName })
                .GroupBy(e => e.CityCode)
                .ToDictionary(g => g.Key, g => g.First().CityName);

            if (allCityCodes.Any())
            {
                var missingCodes = allCityCodes.Where(c => !cityNameLookup.ContainsKey(c)).ToList();
                if (missingCodes.Any())
                {
                    var cityRows = await connection.QueryAsync<(string Code, string FullName)>(
                        "SELECT Code, FullName FROM hr_city WHERE Code IN @Codes",
                        new { Codes = missingCodes });
                    foreach (var row in cityRows)
                        cityNameLookup[row.Code] = row.FullName;
                }
            }

            // ── 8. Merge log + evidence → CommissionHistoryEntry per city×commType ────
            var commissionTypes = new[]
            {
                "CashCommission", "CodCommission", "OverLandCommission",
                "ReturnCodCommission", "CommissionProcess", "FinalCommission"
            };

            var resultEntries = new List<CommissionHistoryEntry>();

            foreach (var cityCode in allCityCodes.OrderBy(c => cityNameLookup.GetValueOrDefault(c, c)))
            {
                var cityName = cityNameLookup.GetValueOrDefault(cityCode, cityCode);

                foreach (var commType in commissionTypes)
                {
                    var key = (cityCode, commType);
                    logsByKey.TryGetValue(key, out var allLogsForKey);
                    var latestLog   = allLogsForKey?.FirstOrDefault(); // newest first
                    evidenceLookup.TryGetValue(key, out var tableEvidence);

                    bool hasLog   = latestLog != null;
                    bool hasTable = tableEvidence != null && tableEvidence.RowCount > 0;
                    string logStatus = latestLog?.Status ?? "";

                    // ── Derived status logic ──────────────────────────────────────────
                    string derivedStatus;
                    string statusSource;

                    if (hasLog && logStatus is "Completed" or "AlreadyProcessed" or "Skipped")
                    {
                        derivedStatus = logStatus;
                        statusSource  = hasTable ? "Both" : "Log";
                    }
                    else if (hasLog && logStatus == "NoData")
                    {
                        derivedStatus = hasTable ? "Processed" : "NoData";
                        statusSource  = hasTable ? "Table" : "Log";
                    }
                    else if (hasTable)
                    {
                        derivedStatus = "Processed";
                        statusSource  = hasLog ? "Both" : "Table";
                    }
                    else if (hasLog)
                    {
                        derivedStatus = logStatus is "Failed" or "Pending" or "Running"
                            ? logStatus : "Pending";
                        statusSource = "Log";
                    }
                    else
                    {
                        derivedStatus = "NoHistory";
                        statusSource  = "None";
                    }

                    // Resolve user names
                    var triggeredByUserId = latestLog?.TriggeredByUserId ?? "";
                    var triggeredByUserName = !string.IsNullOrWhiteSpace(triggeredByUserId)
                        ? userNameMap.GetValueOrDefault(triggeredByUserId)
                        : null;

                    var evidenceUserId   = tableEvidence?.ProcessedByUserId ?? "";
                    var evidenceUserName = !string.IsNullOrWhiteSpace(evidenceUserId)
                        ? userNameMap.GetValueOrDefault(evidenceUserId)
                        : null;

                    resultEntries.Add(new CommissionHistoryEntry
                    {
                        CityCode              = cityCode,
                        CityName              = cityName,
                        CommissionType        = commType,
                        DerivedStatus         = derivedStatus,
                        StatusSource          = statusSource,
                        EvidenceRowCount      = tableEvidence?.RowCount ?? latestLog?.ProcessedCount ?? 0,
                        ProcessedAt           = tableEvidence?.ProcessedAt ?? latestLog?.CompletedAt,
                        ProcessedByUserId     = tableEvidence?.ProcessedByUserId,
                        ErrorMessage          = latestLog?.ErrorMessage,
                        RetryCount            = latestLog?.RetryCount ?? 0,
                        LogEntry              = latestLog,
                        AllLogEntries         = allLogsForKey ?? new List<CommissionAutomationLogEntry>(),
                        AllExecutions         = executionsByKey.TryGetValue(key, out var execsForKey)
                                                    ? execsForKey
                                                    : new List<CommissionExecutionRecord>(),
                        TriggeredByUserName   = triggeredByUserName,
                        EvidenceUserName      = evidenceUserName
                    });
                }
            }

            // Drop cities where every step is NoHistory
            resultEntries = resultEntries
                .GroupBy(e => e.CityCode)
                .Where(g => g.Any(e => e.DerivedStatus != "NoHistory"))
                .SelectMany(g => g)
                .ToList();

            // ── 9. Zone lookup ────────────────────────────────────────────────────────
            var finalCityCodes = resultEntries.Select(e => e.CityCode).Distinct().ToList();
            var cityZones = new Dictionary<string, string>();
            if (finalCityCodes.Any())
            {
                var zoneRows = await connection.QueryAsync<(string CityCode, string ZoneName)>(
                    @"SELECT c.Code AS CityCode, COALESCE(z.FullName, 'N/A') AS ZoneName
                      FROM hr_city c
                      LEFT JOIN hr_regionalzones z ON z.Code = c.RZoneCode
                      WHERE c.Code IN @Codes",
                    new { Codes = finalCityCodes });
                foreach (var row in zoneRows)
                    cityZones[row.CityCode] = row.ZoneName;
            }

            return new CommissionHistoryViewModel
            {
                Year           = year,
                Month          = month,
                JobRunId       = logEntries.Select(e => e.JobRunId).Distinct().LastOrDefault(),
                Entries        = resultEntries,
                AvailableYears = Enumerable.Range(DateTime.Now.Year - 2, 4).ToList(),
                CityZones      = cityZones,
                HasLogData     = logEntries.Any(),
                HasTableData   = evidence.Any(),
                EvidenceErrors = evidenceErrors
            };
        }

        private sealed class AutomationCityValidation
        {
            public string Code { get; init; } = string.Empty;
            public string FullName { get; init; } = string.Empty;
            public string? StationId { get; init; }
            public bool HasStationId { get; init; }
            public bool HasLocationDefinition { get; init; }
            public bool HasStationMapping { get; init; }
            public string SkipReason { get; set; } = string.Empty;

            public bool IsValid => HasStationId && HasLocationDefinition && HasStationMapping;
        }

    }
}
