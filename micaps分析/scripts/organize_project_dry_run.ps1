# =============================================================================
# organize_project_dry_run.ps1
# 用途：Dry-run 检查，只打印将要创建/移动的内容，不执行任何实际操作
# 项目：2026年6月第25号东北冷涡南下过程 MICAPS 分析
# 日期：2026-07-01
# =============================================================================
# 用法：
#   powershell -ExecutionPolicy Bypass -File organize_project_dry_run.ps1
# 或直接在 PowerShell 中：
#   .\organize_project_dry_run.ps1
# =============================================================================

$ErrorActionPreference = "Continue"
$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# --- 项目根目录 ---
$PROJECT_ROOT = "D:\桌面文件存放\天气学分析\MICAPS4.0\micaps分析"

# --- 日志文件 ---
$LOG_DIR = Join-Path $PROJECT_ROOT "logs"
$LOG_FILE = Join-Path $LOG_DIR "dry_run_organize_plan.txt"

# 确保日志目录存在
if (-not (Test-Path $LOG_DIR)) {
    Write-Host "[DRY-RUN] 将创建日志目录: $LOG_DIR" -ForegroundColor Cyan
}

# 清空/创建日志文件
$logHeader = @"
================================================================================
MICAPS 项目目录整理 Dry-Run 计划
================================================================================
项目：2026年6月第25号东北冷涡南下过程分析
项目根目录：$PROJECT_ROOT
执行时间：$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
模式：DRY-RUN（只检查，不执行任何操作）
================================================================================

"@
Set-Content -Path $LOG_FILE -Value $logHeader -Encoding UTF8

function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $line = "[$timestamp] [$Level] $Message"
    Add-Content -Path $LOG_FILE -Value $line -Encoding UTF8
    switch ($Level) {
        "WARN"  { Write-Host $line -ForegroundColor Yellow }
        "ERROR" { Write-Host $line -ForegroundColor Red }
        "REVIEW" { Write-Host $line -ForegroundColor Magenta }
        "CREATE" { Write-Host $line -ForegroundColor Cyan }
        "MOVE"  { Write-Host $line -ForegroundColor Green }
        default { Write-Host $line }
    }
}

Write-Log "=== 开始 Dry-Run 检查 ==="

# =============================================================================
# 第 1 步：检查并列出将创建的新目录
# =============================================================================
Write-Log ""
Write-Log "========================================"
Write-Log "第 1 步：将创建的新目录"
Write-Log "========================================"

$newDirs = @(
    # docs/
    "docs",

    # notes/
    "notes",

    # scripts/ & logs/ (logs 已在上面处理)
    "scripts",

    # archive_unused/
    "archive_unused",
    "archive_unused/before_20260531",
    "archive_unused/after_20260609",
    "archive_unused/non_key_rain_visi",
    "archive_unused/non_research_region_surface",
    "archive_unused/non_research_region_soundings",
    "archive_unused/review_uncertain",

    # processed_data/ 子目录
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

    # raw_data/by_case/ 子目录
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/selected_weathercharts",
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/selected_radar",
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/selected_satellite",
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/selected_soundings",
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/selected_surface_metar",
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/selected_station_obs",

    # raw_data/by_source/ 待补充数据源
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

$dirsToCreate = @()
foreach ($dir in $newDirs) {
    $fullPath = Join-Path $PROJECT_ROOT $dir
    if (Test-Path $fullPath) {
        Write-Log "[已存在] $dir" "INFO"
    } else {
        Write-Log "[将创建] $dir" "CREATE"
        $dirsToCreate += $fullPath
    }
}

Write-Log ""
Write-Log "共需创建目录: $($dirsToCreate.Count) 个"

# =============================================================================
# 第 2 步：检查根目录文档移动
# =============================================================================
Write-Log ""
Write-Log "========================================"
Write-Log "第 2 步：根目录文档 → docs/"
Write-Log "========================================"

$rootDocs = @(
    "存放.md",
    "deep-research-report.md",
    "micaps_analysis_workplan.md",
    "todo_checklist.md"
)

$docMoves = @()
foreach ($doc in $rootDocs) {
    $srcPath = Join-Path $PROJECT_ROOT $doc
    $dstPath = Join-Path $PROJECT_ROOT "docs\$doc"

    if (Test-Path $srcPath) {
        if (Test-Path $dstPath) {
            Write-Log "[跳过-目标已存在] $doc → docs/$doc" "WARN"
        } else {
            Write-Log "[将移动] $doc → docs/$doc" "MOVE"
            $docMoves += @{ Src = $srcPath; Dst = $dstPath; Reason = "根目录文档归入 docs/" }
        }
    } else {
        Write-Log "[未找到] $doc" "WARN"
    }
}

Write-Log "共需移动根目录文档: $($docMoves.Count) 个"

# =============================================================================
# 第 3 步：处理 processed_data 分层
# =============================================================================
Write-Log ""
Write-Log "========================================"
Write-Log "第 3 步：processed_data/ 按层次分层"
Write-Log "========================================"

$processedDir = Join-Path $PROJECT_ROOT "processed_data"
$processedFiles = Get-ChildItem -Path $processedDir -File -ErrorAction SilentlyContinue

$processedMoves = @()
$reviewItems = @()

foreach ($file in $processedFiles) {
    $name = $file.Name
    $src = $file.FullName

    if ($name -match "500hPa" -or $name -match "500hpa") {
        $dst = Join-Path $PROJECT_ROOT "processed_data\micaps_upper_air\500hpa\$name"
        Write-Log "[将移动] processed_data/$name → processed_data/micaps_upper_air/500hpa/$name" "MOVE"
        $processedMoves += @{ Src = $src; Dst = $dst; Reason = "500hPa MICAPS 文件分层" }
    }
    elseif ($name -match "700hPa" -or $name -match "700hpa") {
        $dst = Join-Path $PROJECT_ROOT "processed_data\micaps_upper_air\700hpa\$name"
        Write-Log "[将移动] processed_data/$name → processed_data/micaps_upper_air/700hpa/$name" "MOVE"
        $processedMoves += @{ Src = $src; Dst = $dst; Reason = "700hPa MICAPS 文件分层" }
    }
    elseif ($name -match "850hPa" -or $name -match "850hpa") {
        $dst = Join-Path $PROJECT_ROOT "processed_data\micaps_upper_air\850hpa\$name"
        Write-Log "[将移动] processed_data/$name → processed_data/micaps_upper_air/850hpa/$name" "MOVE"
        $processedMoves += @{ Src = $src; Dst = $dst; Reason = "850hPa MICAPS 文件分层" }
    }
    else {
        Write-Log "[REVIEW] processed_data/$name 无法判断层次，保留在当前位置" "REVIEW"
        $reviewItems += @{ Path = $src; Reason = "processed_data 文件中无法判断层次" }
    }
}

Write-Log "共需移动 processed_data 文件: $($processedMoves.Count) 个"
Write-Log "REVIEW 项目: $($reviewItems.Count) 个"

# =============================================================================
# 第 4 步：检查 figures/ 目录完整性
# =============================================================================
Write-Log ""
Write-Log "========================================"
Write-Log "第 4 步：figures/ 目录完整性检查"
Write-Log "========================================"

$figuresDir = Join-Path $PROJECT_ROOT "figures"
$requiredFigDirs = @(
    "micaps_surface",
    "micaps_500hpa",
    "micaps_700hpa",
    "micaps_850hpa",
    "satellite",
    "radar",
    "sounding",
    "station_timeseries",
    "composite_panels"
)

foreach ($figDir in $requiredFigDirs) {
    $fullPath = Join-Path $figuresDir $figDir
    if (Test-Path $fullPath) {
        $fileCount = @(Get-ChildItem -Path $fullPath -File -ErrorAction SilentlyContinue).Count
        Write-Log "[已存在] figures/$figDir/ (包含 $fileCount 个文件)" "INFO"
    } else {
        Write-Log "[将创建] figures/$figDir/" "CREATE"
        $dirsToCreate += $fullPath
    }
}

Write-Log "注意：figures/ 下已有文件不会被移动或修改"

# =============================================================================
# 第 5 步：检查模板文件
# =============================================================================
Write-Log ""
Write-Log "========================================"
Write-Log "第 5 步：模板文件检查"
Write-Log "========================================"

$templateFiles = @(
    "notes/event_timeline.md",
    "notes/station_metadata.md",
    "notes/synoptic_keypoints.md",
    "notes/references.md",
    "logs/missing_data_checklist.md",
    "raw_data/by_case/20260602_20260608_NE_cold_vortex/case_data_inventory.md",
    "scripts/organize_project_dry_run.ps1",
    "scripts/organize_project_move.ps1",
    "scripts/extract_station_metar.py",
    "scripts/select_key_times.py",
    "scripts/plot_station_timeseries.py"
)

foreach ($tmpl in $templateFiles) {
    $fullPath = Join-Path $PROJECT_ROOT $tmpl
    if (Test-Path $fullPath) {
        Write-Log "[已存在] $tmpl — 跳过创建（不覆盖）" "WARN"
    } else {
        Write-Log "[将创建] $tmpl" "CREATE"
    }
}

# =============================================================================
# 第 6 步：扫描 raw_data/ 中无法判断用途的文件
# =============================================================================
Write-Log ""
Write-Log "========================================"
Write-Log "第 6 步：raw_data/ REVIEW 扫描"
Write-Log "========================================"

$rawDir = Join-Path $PROJECT_ROOT "raw_data"
$unknownFiles = @()

# 检查 by_source 下的零散文件
$bySourceDir = Join-Path $rawDir "by_source"
if (Test-Path $bySourceDir) {
    $sourceFiles = Get-ChildItem -Path $bySourceDir -File -ErrorAction SilentlyContinue
    foreach ($sf in $sourceFiles) {
        Write-Log "[REVIEW] raw_data/by_source/$($sf.Name) — 非预期的根级文件" "REVIEW"
        $unknownFiles += @{ Path = $sf.FullName; Reason = "raw_data/by_source 根级非预期文件" }
    }
}

# 检查 by_case 根级文件
$byCaseDir = Join-Path $rawDir "by_case"
if (Test-Path $byCaseDir) {
    $caseFiles = Get-ChildItem -Path $byCaseDir -File -ErrorAction SilentlyContinue
    foreach ($cf in $caseFiles) {
        Write-Log "[REVIEW] raw_data/by_case/$($cf.Name) — 非预期的根级文件" "REVIEW"
        $unknownFiles += @{ Path = $cf.FullName; Reason = "raw_data/by_case 根级非预期文件" }
    }
}

Write-Log "REVIEW 项目总计: $($reviewItems.Count + $unknownFiles.Count) 个"

# =============================================================================
# 汇总
# =============================================================================
Write-Log ""
Write-Log "========================================"
Write-Log "=== Dry-Run 汇总 ==="
Write-Log "========================================"
Write-Log "项目根目录: $PROJECT_ROOT"
Write-Log "将创建的目录: $($dirsToCreate.Count) 个"
Write-Log "将移动的根目录文档: $($docMoves.Count) 个"
Write-Log "将移动的 processed_data 文件: $($processedMoves.Count) 个"
Write-Log "需要 REVIEW 的项目: $($reviewItems.Count + $unknownFiles.Count) 个"
Write-Log "将创建的模板文件: 待定（见第 5 步）"
Write-Log ""
Write-Log "=== Dry-Run 完成 ==="
Write-Log "日志已保存至: $LOG_FILE"

Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host " Dry-Run 完成！请检查日志文件：" -ForegroundColor Cyan
Write-Host " $LOG_FILE" -ForegroundColor Yellow
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "确认无误后，编辑 organize_project_move.ps1 取消 Move-Item 语句前的注释，然后执行。" -ForegroundColor Green
