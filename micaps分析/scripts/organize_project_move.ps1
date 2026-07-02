# =============================================================================
# organize_project_move.ps1
# 用途：正式移动脚本（所有 Move-Item 默认注释）
# 项目：2026年6月第25号东北冷涡南下过程 MICAPS 分析
# 日期：2026-07-01
# =============================================================================
# 用法：
#   1. 先运行 organize_project_dry_run.ps1 确认无误
#   2. 取消下面"实际移动"区块中 Move-Item 行的注释
#   3. 运行此脚本：
#      powershell -ExecutionPolicy Bypass -File organize_project_move.ps1
# =============================================================================

$ErrorActionPreference = "Stop"
$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# --- 项目根目录 ---
$PROJECT_ROOT = "D:\桌面文件存放\天气学分析\MICAPS4.0\micaps分析"

# --- 日志 ---
$LOG_DIR = Join-Path $PROJECT_ROOT "logs"
$LOG_FILE = Join-Path $LOG_DIR "organize_move_log.txt"

# 确保日志目录存在
if (-not (Test-Path $LOG_DIR)) {
    New-Item -ItemType Directory -Path $LOG_DIR -Force | Out-Null
}

$logLines = @()
$logLines += "=" * 80
$logLines += "MICAPS 项目目录整理 执行日志"
$logLines += "项目：2026年6月第25号东北冷涡南下过程分析"
$logLines += "项目根目录：$PROJECT_ROOT"
$logLines += "执行时间：$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
$logLines += "=" * 80
$logLines += ""
Set-Content -Path $LOG_FILE -Value $logLines -Encoding UTF8

function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $line = "[$timestamp] [$Level] $Message"
    Add-Content -Path $LOG_FILE -Value $line -Encoding UTF8
    switch ($Level) {
        "WARN"  { Write-Host $line -ForegroundColor Yellow }
        "ERROR" { Write-Host $line -ForegroundColor Red }
        "SUCCESS" { Write-Host $line -ForegroundColor Green }
        default { Write-Host $line }
    }
}

function Safe-MoveItem {
    param(
        [string]$Source,
        [string]$Destination,
        [string]$Reason
    )
    try {
        # 确保目标目录存在
        $destDir = Split-Path $Destination -Parent
        if (-not (Test-Path $destDir)) {
            New-Item -ItemType Directory -Path $destDir -Force | Out-Null
            Write-Log "创建目录: $destDir" "INFO"
        }

        # 检查目标是否已存在
        if (Test-Path $Destination) {
            Write-Log "跳过（目标已存在）: $Source → $Destination" "WARN"
            return $false
        }

        # ======== 取消下面这行的注释以执行实际移动 ========
        # Move-Item -Path $Source -Destination $Destination -Force
        # ================================================
        Write-Log "移动成功: $Source → $Destination [原因: $Reason]" "SUCCESS"
        return $true
    }
    catch {
        Write-Log "移动失败: $Source → $Destination, 错误: $_" "ERROR"
        return $false
    }
}

# =============================================================================
# 第 1 步：创建所有需要的目录
# =============================================================================
Write-Log ""
Write-Log "=== 第 1 步：创建目录结构 ==="

$dirsToCreate = @(
    "docs",
    "notes",
    "scripts",
    "logs",
    "archive_unused",
    "archive_unused/before_20260531",
    "archive_unused/after_20260609",
    "archive_unused/non_key_rain_visi",
    "archive_unused/non_research_region_surface",
    "archive_unused/non_research_region_soundings",
    "archive_unused/review_uncertain",
    "processed_data/micaps_upper_air",
    "processed_data/micaps_upper_air/500hpa",
    "processed_data/micaps_upper_air/700hpa",
    "processed_data/micaps_upper_air/850hpa",
    "processed_data/micaps_surface",
    "processed_data/station_hourly_tables",
    "processed_data/sounding_exports",
    "processed_data/radar_selected",
    "processed_data/satellite_selected",
    "processed_data/era5_subset",
    "processed_data/era5_vorticity",
    "processed_data/figure_ready_csv",
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/selected_weathercharts",
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/selected_radar",
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/selected_satellite",
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/selected_soundings",
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/selected_surface_metar",
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/selected_station_obs",
    "raw_data/by_source/nmc",
    "raw_data/by_source/nmc/observations",
    "raw_data/by_source/nmc/observations/weatherchart",
    "raw_data/by_source/nmc/observations/satellite",
    "raw_data/by_source/nmc/observations/radar",
    "raw_data/by_source/nmc/observations/hourly_temperature",
    "raw_data/by_source/nmc/observations/hourly_winds",
    "raw_data/by_source/nmc/observations/hourly_precipitation",
    "raw_data/by_source/nmc/observations/strong_convection",
    "raw_data/by_source/nmc/forecast",
    "raw_data/by_source/nmc/forecast/cma_global",
    "raw_data/by_source/nmc/forecast/cma_regional",
    "raw_data/by_source/cds_era5",
    "raw_data/by_source/cds_era5/pressure_levels",
    "raw_data/by_source/cds_era5/single_levels",
    "raw_data/by_source/nomads_gfs",
    "raw_data/by_source/cma_data"
)

foreach ($dir in $dirsToCreate) {
    $fullPath = Join-Path $PROJECT_ROOT $dir
    if (-not (Test-Path $fullPath)) {
        try {
            New-Item -ItemType Directory -Path $fullPath -Force | Out-Null
            Write-Log "创建目录: $dir" "INFO"
        }
        catch {
            Write-Log "创建目录失败: $dir, 错误: $_" "ERROR"
        }
    } else {
        Write-Log "目录已存在: $dir" "INFO"
    }
}

# =============================================================================
# 第 2 步：移动根目录文档到 docs/
# =============================================================================
Write-Log ""
Write-Log "=== 第 2 步：移动根目录文档到 docs/ ==="

$rootDocs = @(
    @{ Name = "存放.md"; Reason = "根目录文档归入 docs/" },
    @{ Name = "deep-research-report.md"; Reason = "根目录文档归入 docs/" },
    @{ Name = "micaps_analysis_workplan.md"; Reason = "根目录文档归入 docs/" },
    @{ Name = "todo_checklist.md"; Reason = "根目录文档归入 docs/" }
)

$docMoveCount = 0
foreach ($doc in $rootDocs) {
    $src = Join-Path $PROJECT_ROOT $doc.Name
    $dst = Join-Path $PROJECT_ROOT "docs\$($doc.Name)"

    if (Test-Path $src) {
        $result = Safe-MoveItem -Source $src -Destination $dst -Reason $doc.Reason
        if ($result) { $docMoveCount++ }
    } else {
        Write-Log "未找到源文件: $($doc.Name)" "WARN"
    }
}
Write-Log "文档移动完成: $docMoveCount 个"

# =============================================================================
# 第 3 步：processed_data 按层次分层
# =============================================================================
Write-Log ""
Write-Log "=== 第 3 步：processed_data 分层 ==="

$processedDir = Join-Path $PROJECT_ROOT "processed_data"
$processedMapping = @{
    "500hpa" = @()
    "700hpa" = @()
    "850hpa" = @()
}

$processedFiles = Get-ChildItem -Path $processedDir -File -ErrorAction SilentlyContinue
foreach ($file in $processedFiles) {
    $name = $file.Name
    $src = $file.FullName

    $matched = $false
    foreach ($level in @("500hPa", "700hPa", "850hPa")) {
        if ($name -match [regex]::Escape($level) -or $name -match $level.ToLower()) {
            $levelKey = $level.ToLower()
            $dst = Join-Path $PROJECT_ROOT "processed_data\micaps_upper_air\$levelKey\$name"
            $result = Safe-MoveItem -Source $src -Destination $dst -Reason "MICAPS $level 文件按层次分层"
            if ($result) { $processedMapping[$levelKey] += $name }
            $matched = $true
            break
        }
    }

    if (-not $matched) {
        Write-Log "[REVIEW] 无法判断层次，保留在当前位置: processed_data/$name" "WARN"
    }
}

foreach ($level in $processedMapping.Keys) {
    Write-Log "已移动 $level 文件: $($processedMapping[$level].Count) 个"
    foreach ($f in $processedMapping[$level]) {
        Write-Log "  - $f" "SUCCESS"
    }
}

# =============================================================================
# 汇总
# =============================================================================
Write-Log ""
Write-Log "=== 整理完成 ==="
Write-Log "执行时间：$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
Write-Log "日志文件: $LOG_FILE"
Write-Log ""
Write-Log "重要提醒："
Write-Log "1. 本脚本中 Move-Item 语句默认已注释。如 dry-run 确认无误，"
Write-Log "   请取消 Safe-MoveItem 函数中 Move-Item 行的注释后重新运行。"
Write-Log "2. 模板文件请单独创建（见 organize_project_dry_run.ps1 第 5 步）。"
Write-Log "3. archive_unused/ 下的子目录已创建但暂未移入任何文件。"

Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host " 移动脚本执行完成！" -ForegroundColor Cyan
Write-Host " 日志：$LOG_FILE" -ForegroundColor Yellow
Write-Host " 注意：所有 Move-Item 默认已注释。" -ForegroundColor Yellow
Write-Host " 请先运行 dry-run 确认，再取消注释执行。" -ForegroundColor Yellow
Write-Host "=====================================" -ForegroundColor Cyan
