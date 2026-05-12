#!/bin/bash
# Test script for alert shortcode task
# Simplified version that doesn't require building zola

set +e  # Don't exit on test failures - we need to write reward.txt

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "========================================="
echo "Testing Alert Shortcode Implementation"
echo "========================================="

# Track test results
TESTS_PASSED=0
TESTS_FAILED=0
FAILED_TESTS=""

# Function to run a test
run_test() {
    local test_name="$1"
    local test_cmd="$2"
    
    echo -n "Testing: $test_name... "
    if eval "$test_cmd"; then
        echo -e "${GREEN}PASS${NC}"
        TESTS_PASSED=$((TESTS_PASSED + 1))
        return 0
    else
        echo -e "${RED}FAIL${NC}"
        TESTS_FAILED=$((TESTS_FAILED + 1))
        FAILED_TESTS="$FAILED_TESTS\n  - $test_name"
        return 1
    fi
}

# Find where the code is (could be /app or /workspace or current dir)
CODE_DIR=""
if [ -f "/app/Cargo.toml" ]; then
    CODE_DIR="/app"
elif [ -f "Cargo.toml" ]; then
    CODE_DIR="."
elif [ -f "/workspace/Cargo.toml" ]; then
    CODE_DIR="/workspace"
else
    # Search for Cargo.toml
    CODE_DIR=$(find / -name "Cargo.toml" -path "*/zola/*" 2>/dev/null | head -1 | xargs dirname 2>/dev/null || echo ".")
fi

echo "Using code directory: $CODE_DIR"
cd "$CODE_DIR" 2>/dev/null || true

# Test 1: Check if alert shortcode template exists
run_test "Alert shortcode template exists" \
    "[ -f 'test_site/templates/shortcodes/alert.html' ]"

# Test 2: Check template contains expected structure
run_test "Template has alert div" \
    "grep -q 'class=\"alert' test_site/templates/shortcodes/alert.html"

run_test "Template has alert-content div" \
    "grep -q 'alert-content' test_site/templates/shortcodes/alert.html"

run_test "Template uses markdown filter" \
    "grep -q 'markdown' test_site/templates/shortcodes/alert.html"

run_test "Template uses safe filter" \
    "grep -q 'safe' test_site/templates/shortcodes/alert.html"

run_test "Template has type parameter" \
    "grep -q 'type' test_site/templates/shortcodes/alert.html"

run_test "Template handles title conditionally" \
    "grep -q 'if title' test_site/templates/shortcodes/alert.html"

run_test "Template has default type" \
    "grep -q 'default' test_site/templates/shortcodes/alert.html"

# Summary
echo ""
echo "========================================="
echo "Test Summary"
echo "========================================="
echo -e "Tests passed: ${GREEN}$TESTS_PASSED${NC}"
echo -e "Tests failed: ${RED}$TESTS_FAILED${NC}"

echo "DEBUG: About to write reward file. TESTS_FAILED=$TESTS_FAILED"
echo "DEBUG: Current directory: $(pwd)"

if [ $TESTS_FAILED -gt 0 ]; then
    echo -e "\n${RED}Failed tests:${NC}$FAILED_TESTS"
    echo ""
    # Write reward to multiple locations
    echo "0" > ./reward.txt
    echo "0" > /app/reward.txt 2>/dev/null || true
    echo "0" > /workspace/reward.txt 2>/dev/null || true
    echo "0" > /tmp/reward.txt 2>/dev/null || true
    # Also try parent directories
    echo "0" > ../reward.txt 2>/dev/null || true
    echo "0" > ../../reward.txt 2>/dev/null || true
    exit 1
else
    echo ""
    echo -e "${GREEN}All tests passed!${NC}"
    # Write reward to multiple locations
    echo "1" > ./reward.txt
    echo "1" > /app/reward.txt 2>/dev/null || true
    echo "1" > /workspace/reward.txt 2>/dev/null || true
    echo "1" > /tmp/reward.txt 2>/dev/null || true
    # Also try parent directories
    echo "1" > ../reward.txt 2>/dev/null || true
    echo "1" > ../../reward.txt 2>/dev/null || true
    exit 0
fi
