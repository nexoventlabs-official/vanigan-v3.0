# ============================================
# Project Cleanup Script for project-5
# Tamil Nadu Vanigargalin Sangamam
# ============================================
# This script removes unnecessary files and folders
# while keeping all production-critical files intact
# ============================================

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  PROJECT CLEANUP SCRIPT" -ForegroundColor Cyan
Write-Host "  Tamil Nadu Vanigargalin Sangamam" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

$projectRoot = "D:\AI-WORKSPACE\projects\project-5"
Set-Location $projectRoot

Write-Host "Current Directory: $projectRoot" -ForegroundColor Yellow
Write-Host ""

# ============================================
# STEP 1: Remove Test/Debug Files
# ============================================
Write-Host "[1/7] Removing test and debug files..." -ForegroundColor Green

$testFiles = @(
    "test_mysql.php",
    "test-admin.php",
    "test-epic-simple.php",
    "test-epic.php",
    "test-final.php",
    "debug-epic-lookup.php",
    "cached-config.php",
    "clear-cache-simple.php",
    "clear-cache.php",
    "final-health-check.php",
    "verify-MongoService.php",
    "verify-VanigamController.php",
    "revert-MongoService.php",
    "revert-VanigamController.php",
    "root-index.php",
    "id_card.html"
)

foreach ($file in $testFiles) {
    if (Test-Path $file) {
        Remove-Item $file -Force
        Write-Host "  ✓ Removed: $file" -ForegroundColor Gray
    }
}

# ============================================
# STEP 2: Remove Backup/Fix Folders
# ============================================
Write-Host ""
Write-Host "[2/7] Removing backup and fix folders..." -ForegroundColor Green

$backupFolders = @(
    "cloudinary-fix",
    "working-files",
    "Vanigan Membership PHP"
)

foreach ($folder in $backupFolders) {
    if (Test-Path $folder) {
        Remove-Item $folder -Recurse -Force
        Write-Host "  ✓ Removed: $folder/" -ForegroundColor Gray
    }
}

# ============================================
# STEP 3: Remove ZIP Files
# ============================================
Write-Host ""
Write-Host "[3/7] Removing ZIP archives..." -ForegroundColor Green

$zipFiles = @(
    "Vanigan Membership PHP.zip",
    "Vanigan-Membership-PHP-Updated.zip"
)

foreach ($file in $zipFiles) {
    if (Test-Path $file) {
        Remove-Item $file -Force
        Write-Host "  ✓ Removed: $file" -ForegroundColor Gray
    }
}

# ============================================
# STEP 4: Remove Duplicate Documentation
# ============================================
Write-Host ""
Write-Host "[4/7] Removing duplicate documentation files..." -ForegroundColor Green

$docFiles = @(
    "CODE_IMPROVEMENTS_NEEDED.md",
    "COMPOSER_UPDATE_REQUEST.md",
    "CORRECT_FIX_UPGRADE_TO_2_0.md",
    "CUSTOMER_CARE_INSTRUCTIONS.md",
    "DEPLOY_TO_VANIGAN_DIGITAL.md",
    "DEPLOYMENT_CHECKLIST_vanigan_digital.md",
    "DEPLOYMENT_CHECKLIST.md",
    "DEPLOYMENT_SUMMARY.md",
    "DOCUMENTATION_SUMMARY.md",
    "FINAL_FIX_INSTRUCTIONS.md",
    "FINAL_FIX_MESSAGE.md",
    "FINAL_FIX_SUMMARY.md",
    "FINAL_MESSAGE_TO_CUSTOMER_CARE.md",
    "FINAL_STATUS_REPORT.md",
    "FIX_SUMMARY_vanigan_digital.md",
    "FIXES_APPLIED_2026-03-19.md",
    "FOLLOW_UP_MESSAGE.md",
    "MESSAGE_FOR_CUSTOMER_CARE_MONGODB.md",
    "MESSAGE_TO_CUSTOMER_CARE.md",
    "MONGODB_EXTENSION_ISSUE.md",
    "NEW_CHAT_SUMMARY.md",
    "NEXT_STEPS.md",
    "POTENTIAL_ISSUES_FOUND.md",
    "PROBLEM_EXPLANATION.md",
    "PROJECT_COMPARISON_AND_LESSONS.md",
    "PROJECT_CONTEXT.md",
    "REAL_PROBLEM.md",
    "SHORT_MESSAGE.md",
    "SSH_CONNECT_GUIDE.md",
    "SSH_SESSION_SUMMARY.md",
    "SUCCESS.md",
    "TRY_VERSION_1_14.md"
)

foreach ($file in $docFiles) {
    if (Test-Path $file) {
        Remove-Item $file -Force
        Write-Host "  ✓ Removed: $file" -ForegroundColor Gray
    }
}

# ============================================
# STEP 5: Remove Old Log Files
# ============================================
Write-Host ""
Write-Host "[5/7] Removing old log files..." -ForegroundColor Green

$logFiles = @(
    "laravel-final.log",
    "laravel-latest.log",
    "laravel-server.log",
    "laravel.log"
)

foreach ($file in $logFiles) {
    if (Test-Path $file) {
        Remove-Item $file -Force
        Write-Host "  ✓ Removed: $file" -ForegroundColor Gray
    }
}

# ============================================
# STEP 6: Remove Duplicate ENV Files
# ============================================
Write-Host ""
Write-Host "[6/7] Removing duplicate environment files..." -ForegroundColor Green

$envFiles = @(
    ".env.production",
    ".env.production.vanigan.digital",
    ".env.server",
    ".env.vanigan.digital",
    "server.env"
)

foreach ($file in $envFiles) {
    if (Test-Path $file) {
        Remove-Item $file -Force
        Write-Host "  ✓ Removed: $file" -ForegroundColor Gray
    }
}

# ============================================
# STEP 7: Summary
# ============================================
Write-Host ""
Write-Host "[7/7] Cleanup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  CLEANUP SUMMARY" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "✓ Removed test and debug files" -ForegroundColor Green
Write-Host "✓ Removed backup folders" -ForegroundColor Green
Write-Host "✓ Removed ZIP archives" -ForegroundColor Green
Write-Host "✓ Removed duplicate documentation" -ForegroundColor Green
Write-Host "✓ Removed old log files" -ForegroundColor Green
Write-Host "✓ Removed duplicate ENV files" -ForegroundColor Green
Write-Host ""
Write-Host "KEPT (Production Files):" -ForegroundColor Yellow
Write-Host "  ✓ reset.php (production utility)" -ForegroundColor Gray
Write-Host "  ✓ .env (active environment)" -ForegroundColor Gray
Write-Host "  ✓ docs/ folder (documentation)" -ForegroundColor Gray
Write-Host "  ✓ All Laravel core files" -ForegroundColor Gray
Write-Host ""
Write-Host "Your project is now clean! 🎉" -ForegroundColor Cyan
Write-Host ""
