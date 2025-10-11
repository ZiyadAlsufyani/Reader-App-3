#!/bin/bash
# Test Runner Script for Reader App (Unix/macOS)
# Provides various test execution options

GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "========================================"
echo "  Reader App - Automated Test Suite"
echo "========================================"
echo ""

show_menu() {
    echo "Please select an option:"
    echo ""
    echo "1. Run all tests"
    echo "2. Run tests with coverage"
    echo "3. Run unit tests only"
    echo "4. Run validators tests"
    echo "5. Run provider tests"
    echo "6. Run model tests"
    echo "7. Generate HTML coverage report"
    echo "8. View coverage report"
    echo "9. Install dependencies"
    echo "0. Exit"
    echo ""
}

run_all_tests() {
    echo -e "${BLUE}Running all tests...${NC}"
    echo ""
    flutter test
    echo ""
}

run_coverage() {
    echo -e "${BLUE}Running tests with coverage...${NC}"
    echo ""
    flutter test --coverage
    echo ""
    echo -e "${GREEN}Coverage report generated at: coverage/lcov.info${NC}"
    echo ""
}

run_unit_tests() {
    echo -e "${BLUE}Running unit tests only...${NC}"
    echo ""
    flutter test test/unit/
    echo ""
}

run_validators() {
    echo -e "${BLUE}Running validator tests...${NC}"
    echo ""
    flutter test test/unit/network/auth/validators_test.dart
    echo ""
}

run_providers() {
    echo -e "${BLUE}Running provider tests...${NC}"
    echo ""
    flutter test test/unit/providers/
    echo ""
}

run_models() {
    echo -e "${BLUE}Running model tests...${NC}"
    echo ""
    flutter test test/unit/models/
    echo ""
}

generate_html_report() {
    echo -e "${BLUE}Generating HTML coverage report...${NC}"
    echo ""
    flutter test --coverage
    echo ""
    
    if ! command -v genhtml &> /dev/null; then
        echo -e "${RED}ERROR: genhtml not found!${NC}"
        echo "Please install lcov:"
        echo "  macOS: brew install lcov"
        echo "  Linux: sudo apt-get install lcov"
        echo ""
        return 1
    fi
    
    echo "Generating HTML report..."
    genhtml coverage/lcov.info -o coverage/html
    echo ""
    echo -e "${GREEN}HTML report generated at: coverage/html/index.html${NC}"
    echo ""
}

view_report() {
    echo -e "${BLUE}Opening coverage report...${NC}"
    echo ""
    
    if [ -f "coverage/html/index.html" ]; then
        if [[ "$OSTYPE" == "darwin"* ]]; then
            open coverage/html/index.html
        else
            xdg-open coverage/html/index.html
        fi
    else
        echo -e "${RED}Coverage report not found!${NC}"
        echo "Run option 7 first to generate the report."
    fi
    echo ""
}

install_deps() {
    echo -e "${BLUE}Installing/updating dependencies...${NC}"
    echo ""
    flutter pub get
    echo ""
    echo -e "${GREEN}Dependencies installed successfully!${NC}"
    echo ""
}

while true; do
    show_menu
    read -p "Enter your choice (0-9): " choice
    
    case $choice in
        1) run_all_tests ;;
        2) run_coverage ;;
        3) run_unit_tests ;;
        4) run_validators ;;
        5) run_providers ;;
        6) run_models ;;
        7) generate_html_report ;;
        8) view_report ;;
        9) install_deps ;;
        0) 
            echo ""
            echo "Thank you for using the test suite!"
            echo ""
            exit 0
            ;;
        *)
            echo -e "${RED}Invalid choice! Please try again.${NC}"
            echo ""
            ;;
    esac
done
