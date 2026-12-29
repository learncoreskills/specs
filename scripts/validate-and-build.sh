#!/bin/bash

# Pre-commit validation agent
# Validates the entire project before committing

set +e  # Don't exit on error, we'll handle errors in the summary

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Counters
PASSED=0
FAILED=0
WARNINGS=0

# Helper functions
log_step() {
    echo -e "${BLUE}➜${NC} $1"
}

log_success() {
    echo -e "${GREEN}✓${NC} $1"
    ((PASSED++))
}

log_error() {
    echo -e "${RED}✗${NC} $1"
    ((FAILED++))
}

log_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
    ((WARNINGS++))
}

log_section() {
    echo ""
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# Validation functions
validate_git_status() {
    log_section "Git Status Check"

    if git diff --quiet; then
        log_success "No unstaged changes"
    else
        log_warning "Unstaged changes detected"
    fi
}

validate_specs() {
    log_section "Specs Repository Validation"

    log_step "Checking spec files structure..."
    # Check for spec files in feature directories (specs/feature/*/)
    spec_count=$(find specs/feature -maxdepth 2 -name "spec.md" | wc -l)
    plan_count=$(find specs/feature -maxdepth 2 -name "plan.md" | wc -l)
    task_count=$(find specs/feature -maxdepth 2 -name "tasks.md" | wc -l)

    if [ "$spec_count" -gt 0 ] && [ "$plan_count" -gt 0 ] && [ "$task_count" -gt 0 ]; then
        log_success "Spec files present in feature directories (found $spec_count spec.md, $plan_count plan.md, $task_count tasks.md)"
    else
        log_warning "Some spec files missing (found spec.md: $spec_count, plan.md: $plan_count, tasks.md: $task_count)"
    fi
}

validate_app() {
    log_section "App Repository Validation"

    if [ ! -d "../app" ]; then
        log_warning "App repository not found at ../app"
        return
    fi

    cd ../app

    log_step "Checking Node.js dependencies..."
    if [ -d "node_modules" ]; then
        log_success "node_modules exists"
    else
        log_warning "node_modules not installed - run 'npm install'"
    fi

    log_step "Checking TypeScript compilation..."
    if npm run typecheck 2>/dev/null; then
        log_success "TypeScript compilation successful"
    else
        log_error "TypeScript compilation failed"
    fi

    log_step "Running tests..."
    if npm run test 2>/dev/null; then
        log_success "Tests passed"
    else
        log_error "Tests failed"
    fi

    log_step "Checking linting..."
    if npm run lint 2>/dev/null; then
        log_success "Linting passed"
    else
        log_warning "Linting issues found"
    fi

    cd - > /dev/null
}

validate_blog() {
    log_section "Blog Repository Validation"

    if [ ! -d "../blog" ]; then
        log_warning "Blog repository not found at ../blog"
        return
    fi

    cd ../blog

    log_step "Checking blog structure..."
    if [ -d "posts" ] || [ -d "src" ]; then
        log_success "Blog directory structure present"
    else
        log_warning "Blog structure incomplete"
    fi

    cd - > /dev/null
}

validate_commit_readiness() {
    log_section "Commit Readiness Check"

    log_step "Checking git status..."
    if git status --porcelain | grep -q .; then
        log_success "Changes ready to commit"
    else
        log_warning "No changes staged for commit"
    fi

    log_step "Verifying branch..."
    BRANCH=$(git rev-parse --abbrev-ref HEAD)
    log_success "Current branch: $BRANCH"
}

print_summary() {
    log_section "Validation Summary"

    echo ""
    echo -e "  ${GREEN}Passed:${NC}   $PASSED"
    echo -e "  ${YELLOW}Warnings:${NC} $WARNINGS"
    echo -e "  ${RED}Failed:${NC}   $FAILED"
    echo ""

    if [ $FAILED -eq 0 ]; then
        echo -e "${GREEN}✓ All validations passed! Ready to commit.${NC}"
        return 0
    else
        echo -e "${RED}✗ Validation failed. Fix issues before committing.${NC}"
        return 1
    fi
}

# Main execution
main() {
    echo -e "${BLUE}"
    echo "╔════════════════════════════════════════════════════════════════════════════════╗"
    echo "║           Pre-Commit Validation Agent                                         ║"
    echo "║           Validating project structure, builds, and tests                     ║"
    echo "╚════════════════════════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"

    validate_git_status
    validate_specs
    validate_app
    validate_blog
    validate_commit_readiness

    print_summary
}

# Run main function
main
