#!/bin/bash
# Quick Test Runner Script for Widget Tests
# Usage: ./run_widget_tests.sh [option]
# Options: all, auth, main, profile, coverage, watch

TEST_TYPE="${1:-all}"

echo "=================================================="
echo "   Reader App - Widget Test Runner"
echo "=================================================="
echo ""

case "$TEST_TYPE" in
    all)
        echo "Running all widget tests..."
        flutter test test/widget/
        ;;
    auth)
        echo "Running authentication widget tests..."
        flutter test test/widget/auth/
        ;;
    main)
        echo "Running main widget tests..."
        flutter test test/widget/mainwidget/
        ;;
    profile)
        echo "Running profile widget tests..."
        flutter test test/widget/profile/
        ;;
    coverage)
        echo "Running all tests with coverage..."
        flutter test --coverage test/widget/
        echo ""
        echo "Coverage report generated at: coverage/lcov.info"
        echo "To view HTML report, install lcov and run:"
        echo "  genhtml coverage/lcov.info -o coverage/html"
        ;;
    watch)
        echo "Running tests in watch mode..."
        echo "Tests will re-run when files change"
        flutter test --watch test/widget/
        ;;
    *)
        echo "Unknown test type: $TEST_TYPE"
        echo ""
        echo "Available options:"
        echo "  all       - Run all widget tests (default)"
        echo "  auth      - Run authentication tests only"
        echo "  main      - Run main widget tests only"
        echo "  profile   - Run profile widget tests only"
        echo "  coverage  - Run all tests with coverage report"
        echo "  watch     - Run tests in watch mode"
        echo ""
        echo "Example:"
        echo "  ./run_widget_tests.sh auth"
        exit 1
        ;;
esac

echo ""
echo "=================================================="
echo "   Test run complete!"
echo "=================================================="
