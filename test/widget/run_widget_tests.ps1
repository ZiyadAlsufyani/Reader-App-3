#!/usr/bin/env pwsh
# Quick Test Runner Script for Widget Tests
# Usage: .\run_widget_tests.ps1 [option]
# Options: all, auth, main, profile, coverage, watch

param(
    [string]$TestType = "all"
)

Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "   Reader App - Widget Test Runner" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

switch ($TestType.ToLower()) {
    "all" {
        Write-Host "Running all widget tests..." -ForegroundColor Yellow
        flutter test test/widget/
    }
    "auth" {
        Write-Host "Running authentication widget tests..." -ForegroundColor Yellow
        flutter test test/widget/auth/
    }
    "main" {
        Write-Host "Running main widget tests..." -ForegroundColor Yellow
        flutter test test/widget/mainwidget/
    }
    "profile" {
        Write-Host "Running profile widget tests..." -ForegroundColor Yellow
        flutter test test/widget/profile/
    }
    "coverage" {
        Write-Host "Running all tests with coverage..." -ForegroundColor Yellow
        flutter test --coverage test/widget/
        Write-Host ""
        Write-Host "Coverage report generated at: coverage/lcov.info" -ForegroundColor Green
        Write-Host "To view HTML report, install lcov and run:" -ForegroundColor Cyan
        Write-Host "  genhtml coverage/lcov.info -o coverage/html" -ForegroundColor White
    }
    "watch" {
        Write-Host "Running tests in watch mode..." -ForegroundColor Yellow
        Write-Host "Tests will re-run when files change" -ForegroundColor Gray
        flutter test --watch test/widget/
    }
    default {
        Write-Host "Unknown test type: $TestType" -ForegroundColor Red
        Write-Host ""
        Write-Host "Available options:" -ForegroundColor Yellow
        Write-Host "  all       - Run all widget tests (default)"
        Write-Host "  auth      - Run authentication tests only"
        Write-Host "  main      - Run main widget tests only"
        Write-Host "  profile   - Run profile widget tests only"
        Write-Host "  coverage  - Run all tests with coverage report"
        Write-Host "  watch     - Run tests in watch mode"
        Write-Host ""
        Write-Host "Example:" -ForegroundColor Cyan
        Write-Host "  .\run_widget_tests.ps1 auth" -ForegroundColor White
        exit 1
    }
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "   Test run complete!" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
