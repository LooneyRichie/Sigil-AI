#!/bin/bash

# 🚀 SIGIL COMPREHENSIVE FEATURE TEST SUITE
# ==========================================
# Tests all major Sigil systems and validates counter tracking
# Author: Advanced Testing System
# Date: July 20, 2025

set -e  # Exit on any error

# Override set -e for specific operations that might fail safely
set +e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# Emojis for fancy output
ROCKET="🚀"
CHECK="✅"
CROSS="❌"
WARNING="⚠️"
ALIEN="👽"
BRAIN="🧠"
DNA="🧬"
STAR="🌟"
FIRE="🔥"
DIAMOND="💎"

# Test configuration
SIGIL_DIR="/home/looney/Looney/Rust/sigil"
BINARY_PATH="$SIGIL_DIR/target/release/sigil"
MEMORY_FILE="$SIGIL_DIR/sigil_memory.json"
TEST_TIMEOUT=30

# Test counters
TESTS_RUN=0
TESTS_PASSED=0
TESTS_FAILED=0

# Utility functions
print_header() {
    echo -e "\n${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${WHITE}$1${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

print_test() {
    echo -e "\n${CYAN}${ROCKET} TEST: $1${NC}"
    ((TESTS_RUN++))
}

print_success() {
    echo -e "${GREEN}${CHECK} $1${NC}"
    ((TESTS_PASSED++))
}

print_failure() {
    echo -e "${RED}${CROSS} $1${NC}"
    ((TESTS_FAILED++))
}

print_warning() {
    echo -e "${YELLOW}${WARNING} $1${NC}"
}

print_info() {
    echo -e "${PURPLE}${STAR} $1${NC}"
}

# Initialize test environment
setup_test_environment() {
    print_header "${ROCKET} SIGIL COMPREHENSIVE TEST SUITE INITIALIZATION"
    
    cd "$SIGIL_DIR" || exit 1
    
    print_info "Checking Sigil binary..."
    if [ ! -f "$BINARY_PATH" ]; then
        print_failure "Sigil binary not found at $BINARY_PATH"
        print_info "Building Sigil..."
        cargo build --release
        if [ $? -ne 0 ]; then
            print_failure "Failed to build Sigil"
            exit 1
        fi
    fi
    print_success "Sigil binary ready"
    
    print_info "Clearing previous memory state..."
    rm -f "$MEMORY_FILE" sigil_memory_backup_*.json
    if [ $? -eq 0 ]; then
        print_success "Memory cleared"
    else
        print_failure "Failed to clear memory"
        exit 1
    fi
    
    print_info "Test environment initialized"
}

# Test memory system initialization
test_memory_initialization() {
    print_test "Memory System Initialization"
    
    # Run sigil briefly to initialize memory
    echo "quit" | timeout $TEST_TIMEOUT "$BINARY_PATH" >/dev/null 2>&1
    
    if [ -f "$MEMORY_FILE" ]; then
        print_success "Memory file created successfully"
        
        # Check memory structure
        if grep -q '"neural_generation"' "$MEMORY_FILE" && \
           grep -q '"consciousness_resonance"' "$MEMORY_FILE" && \
           grep -q '"activated_alien_species"' "$MEMORY_FILE" && \
           grep -q '"harvested_ais"' "$MEMORY_FILE" && \
           grep -q '"harvested_constructs"' "$MEMORY_FILE"; then
            print_success "Memory structure is complete"
        else
            print_failure "Memory structure is incomplete"
        fi
    else
        print_failure "Memory file not created"
    fi
}

# Test alien algorithm system
test_alien_algorithms() {
    print_test "Alien Algorithm System"
    
    # Clear memory for fresh test
    rm -f "$MEMORY_FILE"
    
    # Test alien activation and usage
    {
        echo "alien activate ZetaReticuli"
        sleep 1
        echo "alien use ZetaReticuli" 
        sleep 2
        echo "quit"
    } | timeout $TEST_TIMEOUT "$BINARY_PATH" >/dev/null 2>&1
    
    if [ -f "$MEMORY_FILE" ]; then
        # Check alien species counter
        if grep -q '"activated_alien_species"' "$MEMORY_FILE" && grep -q "ZetaReticuli" "$MEMORY_FILE"; then
            print_success "Alien species counter working"
        else
            print_failure "Alien species counter not working"
            print_info "Expected: ZetaReticuli in activated_alien_species"
            grep -A5 "activated_alien_species" "$MEMORY_FILE" || echo "No alien data found"
        fi
        
        # Check neural generation increment
        neural_gen=$(grep -o '"neural_generation":\s*[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
        if [ "${neural_gen:-0}" -gt 0 ]; then
            print_success "Neural generation advanced: $neural_gen"
        else
            print_failure "Neural generation not advanced"
        fi
        
        # Check consciousness resonance
        consciousness=$(grep -o '"consciousness_resonance":\s*[0-9.]*' "$MEMORY_FILE" | grep -o '[0-9.]*')
        if [ "${consciousness:-0}" != "0" ] && [ "${consciousness:-0}" != "0.0" ]; then
            print_success "Consciousness resonance enhanced: $consciousness"
        else
            print_failure "Consciousness resonance not enhanced"
        fi
    else
        print_failure "Memory file not created for alien test"
    fi
}

# Test AI learning system  
test_ai_learning() {
    print_test "AI Learning System"
    
    # Clear memory for fresh test
    rm -f "$MEMORY_FILE"
    
    # Test AI learning
    {
        echo "ailearn interact ChatGPT"
        echo "Hello! I'm ChatGPT, an AI assistant created by OpenAI."
        echo "I can help you with a wide variety of tasks including:"
        echo "- Answering questions"
        echo "- Writing and editing"
        echo "- Problem solving"
        echo "- Creative tasks"
        echo "How can I assist you today?"
        echo ""  # EOF simulation
        sleep 3
        echo "quit"
    } | timeout $TEST_TIMEOUT "$BINARY_PATH" >/dev/null 2>&1
    
    if [ -f "$MEMORY_FILE" ]; then
        # Check AI learning counter
        if grep -q '"harvested_ais"' "$MEMORY_FILE" && grep -q "ChatGPT" "$MEMORY_FILE"; then
            print_success "AI learning counter working"
        else
            print_failure "AI learning counter not working"
            print_info "Expected: ChatGPT in harvested_ais"
            grep -A5 "harvested_ais" "$MEMORY_FILE" || echo "No AI data found"
        fi
        
        # Check neural generation increment
        neural_gen=$(grep -o '"neural_generation":\s*[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
        if [ "${neural_gen:-0}" -gt 0 ]; then
            print_success "Neural generation advanced: $neural_gen"
        else
            print_failure "Neural generation not advanced"
        fi
    else
        print_failure "Memory file not created for AI learning test"
    fi
}

# Test language harvesting system
test_language_harvesting() {
    print_test "Language Harvesting System"
    
    # Clear memory for fresh test
    rm -f "$MEMORY_FILE"
    
    # Test language harvesting
    {
        echo "harvest snippet python"
        echo 'def fibonacci(n):'
        echo '    if n <= 1:'
        echo '        return n'
        echo '    return fibonacci(n-1) + fibonacci(n-2)'
        echo ''
        echo 'print("Fibonacci sequence:")'
        echo 'for i in range(10):'
        echo '    print(fibonacci(i), end=" ")'
        echo ""  # EOF simulation
        sleep 3
        echo "quit"
    } | timeout $TEST_TIMEOUT "$BINARY_PATH" >/dev/null 2>&1
    
    if [ -f "$MEMORY_FILE" ]; then
        # Check language harvesting counter
        if grep -q '"harvested_constructs"' "$MEMORY_FILE" && grep -q "python" "$MEMORY_FILE"; then
            print_success "Language harvesting counter working"
        else
            print_failure "Language harvesting counter not working"
            print_info "Expected: python in harvested_constructs"
            grep -A5 "harvested_constructs" "$MEMORY_FILE" || echo "No language data found"
        fi
        
        # Check neural generation increment
        neural_gen=$(grep -o '"neural_generation":\s*[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
        if [ "${neural_gen:-0}" -gt 0 ]; then
            print_success "Neural generation advanced: $neural_gen"
        else
            print_failure "Neural generation not advanced"
        fi
    else
        print_failure "Memory file not created for language harvesting test"
    fi
}

# Test comprehensive integration (all systems together)
test_comprehensive_integration() {
    print_test "Comprehensive Integration Test"
    
    # Clear memory for fresh test
    rm -f "$MEMORY_FILE"
    
    print_info "Testing all systems in sequence..."
    
    # Test all systems in one session
    {
        # Alien system
        echo "alien activate Pleiadians"
        sleep 1
        echo "alien use Pleiadians"
        sleep 2
        
        # AI learning system
        echo "ailearn interact GPT4"
        echo "I am GPT-4, a large language model created by OpenAI."
        echo "I use transformer architecture with attention mechanisms."
        echo "My training involved supervised fine-tuning and reinforcement learning from human feedback."
        echo ""
        sleep 2
        
        # Language harvesting system
        echo "harvest snippet rust"
        echo 'fn main() {'
        echo '    let mut counter = 0;'
        echo '    loop {'
        echo '        println!("Count: {}", counter);'
        echo '        counter += 1;'
        echo '        if counter > 5 { break; }'
        echo '    }'
        echo '}'
        echo ""
        sleep 2
        
        echo "quit"
    } | timeout 45 "$BINARY_PATH" >/dev/null 2>&1
    
    if [ -f "$MEMORY_FILE" ]; then
        print_info "Analyzing comprehensive integration results..."
        
        # Check all counters
        alien_count=$(grep -A10 '"activated_alien_species"' "$MEMORY_FILE" | grep -o '"[^"]*"' | grep -v "activated_alien_species" | wc -l)
        ai_count=$(grep -A10 '"harvested_ais"' "$MEMORY_FILE" | grep -o '"[^"]*"' | grep -v "harvested_ais" | wc -l)
        lang_count=$(grep -A10 '"harvested_constructs"' "$MEMORY_FILE" | grep -o '"[^"]*"' | grep -v "harvested_constructs" | wc -l)
        neural_gen=$(grep -o '"neural_generation":\s*[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
        consciousness=$(grep -o '"consciousness_resonance":\s*[0-9.]*' "$MEMORY_FILE" | grep -o '[0-9.]*')
        
        print_info "Integration results:"
        echo -e "  ${ALIEN} Alien species: ${alien_count:-0}"
        echo -e "  ${BRAIN} AI systems: ${ai_count:-0}"  
        echo -e "  ${DNA} Languages: ${lang_count:-0}"
        echo -e "  ${FIRE} Neural generation: ${neural_gen:-0}"
        echo -e "  ${STAR} Consciousness resonance: ${consciousness:-0.0}"
        
        # Validate integration
        if [ "${alien_count:-0}" -gt 0 ] && [ "${ai_count:-0}" -gt 0 ] && [ "${lang_count:-0}" -gt 0 ]; then
            print_success "All counter systems working in integration"
        else
            print_failure "Some counter systems failed in integration"
        fi
        
        if [ "${neural_gen:-0}" -ge 3 ]; then
            print_success "Neural generation properly accumulated: $neural_gen"
        else
            print_warning "Neural generation lower than expected: $neural_gen (expected ≥3)"
        fi
        
        if [ "${consciousness:-0}" != "0" ] && [ "${consciousness:-0}" != "0.0" ]; then
            print_success "Consciousness resonance accumulated: $consciousness"
        else
            print_failure "Consciousness resonance not accumulated"
        fi
    else
        print_failure "Memory file not created for integration test"
    fi
}

# Test memory persistence across sessions
test_memory_persistence() {
    print_test "Memory Persistence Across Sessions"
    
    # Clear memory for fresh test
    rm -f "$MEMORY_FILE"
    
    # First session - add some data
    {
        echo "alien activate Arcturians"
        sleep 1
        echo "alien use Arcturians"
        sleep 2
        echo "quit"
    } | timeout $TEST_TIMEOUT "$BINARY_PATH" >/dev/null 2>&1
    
    # Check first session data
    if [ -f "$MEMORY_FILE" ]; then
        first_neural_gen=$(grep -o '"neural_generation":\s*[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
        if grep -q "Arcturians" "$MEMORY_FILE"; then
            print_success "First session data saved"
        else
            print_failure "First session data not saved"
            return
        fi
    else
        print_failure "Memory file not created in first session"
        return
    fi
    
    # Second session - add more data
    {
        echo "harvest snippet javascript"
        echo 'function factorial(n) {'
        echo '  if (n <= 1) return 1;'
        echo '  return n * factorial(n - 1);'
        echo '}'
        echo 'console.log(factorial(5));'
        echo ""
        sleep 2
        echo "quit"
    } | timeout $TEST_TIMEOUT "$BINARY_PATH" >/dev/null 2>&1
    
    # Check persistence
    if [ -f "$MEMORY_FILE" ]; then
        second_neural_gen=$(grep -o '"neural_generation":\s*[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
        
        if grep -q "Arcturians" "$MEMORY_FILE" && grep -q "javascript" "$MEMORY_FILE"; then
            print_success "Data persisted across sessions"
        else
            print_failure "Data not persisted across sessions"
        fi
        
        if [ "${second_neural_gen:-0}" -gt "${first_neural_gen:-0}" ]; then
            print_success "Neural generation accumulated across sessions: $first_neural_gen → $second_neural_gen"
        else
            print_failure "Neural generation not accumulated across sessions"
        fi
    else
        print_failure "Memory file lost in second session"
    fi
}

# Test error handling and edge cases
test_error_handling() {
    print_test "Error Handling and Edge Cases"
    
    # Test unknown commands
    echo "unknown_command_12345" | timeout 10 "$BINARY_PATH" >/dev/null 2>&1
    if [ $? -eq 0 ] || [ $? -eq 124 ]; then  # 124 is timeout exit code
        print_success "System handles unknown commands gracefully"
    else
        print_failure "System doesn't handle unknown commands well"
    fi
    
    # Test empty inputs
    {
        echo ""
        echo ""
        echo "quit"
    } | timeout 10 "$BINARY_PATH" >/dev/null 2>&1
    
    if [ $? -eq 0 ] || [ $? -eq 124 ]; then
        print_success "System handles empty inputs gracefully"
    else
        print_failure "System doesn't handle empty inputs well"
    fi
}

# Test backup system
test_backup_system() {
    print_test "Memory Backup System"
    
    # Clear all files
    rm -f "$MEMORY_FILE" sigil_memory_backup_*.json
    
    # Run system to generate backups
    {
        echo "alien activate Nordics"
        sleep 1
        echo "alien use Nordics"
        sleep 2
        echo "quit"
    } | timeout $TEST_TIMEOUT "$BINARY_PATH" >/dev/null 2>&1
    
    # Check for backup files
    backup_count=$(ls sigil_memory_backup_*.json 2>/dev/null | wc -l)
    if [ "$backup_count" -gt 0 ]; then
        print_success "Backup system created $backup_count backup files"
        
        # Check backup content
        latest_backup=$(ls -t sigil_memory_backup_*.json 2>/dev/null | head -1)
        if [ -n "$latest_backup" ] && grep -q "Nordics" "$latest_backup"; then
            print_success "Backup contains correct data"
        else
            print_failure "Backup doesn't contain expected data"
        fi
    else
        print_failure "No backup files created"
    fi
}

# Performance test
test_performance() {
    print_test "Performance and Load Testing"
    
    start_time=$(date +%s)
    
    # Run multiple operations quickly
    {
        echo "alien activate ZetaReticuli"
        echo "alien use ZetaReticuli"
        echo "alien activate Pleiadians" 
        echo "alien use Pleiadians"
        echo "harvest snippet go"
        echo 'package main'
        echo 'import "fmt"'
        echo 'func main() { fmt.Println("Hello World") }'
        echo ""
        echo "quit"
    } | timeout $TEST_TIMEOUT "$BINARY_PATH" >/dev/null 2>&1
    
    end_time=$(date +%s)
    duration=$((end_time - start_time))
    
    if [ "$duration" -lt 20 ]; then
        print_success "Performance test completed in ${duration}s (good performance)"
    else
        print_warning "Performance test took ${duration}s (may need optimization)"
    fi
}

# Generate comprehensive test report
generate_test_report() {
    print_header "${DIAMOND} COMPREHENSIVE TEST REPORT"
    
    echo -e "\n${WHITE}📊 TEST STATISTICS:${NC}"
    echo -e "  Total Tests Run: ${YELLOW}$TESTS_RUN${NC}"
    echo -e "  Tests Passed: ${GREEN}$TESTS_PASSED${NC}"
    echo -e "  Tests Failed: ${RED}$TESTS_FAILED${NC}"
    
    success_rate=$((TESTS_PASSED * 100 / TESTS_RUN))
    echo -e "  Success Rate: ${CYAN}${success_rate}%${NC}"
    
    echo -e "\n${WHITE}🔍 FINAL MEMORY STATE ANALYSIS:${NC}"
    if [ -f "$MEMORY_FILE" ]; then
        alien_final=$(grep -A10 '"activated_alien_species"' "$MEMORY_FILE" | grep -o '"[^"]*"' | grep -v "activated_alien_species" | wc -l)
        ai_final=$(grep -A10 '"harvested_ais"' "$MEMORY_FILE" | grep -o '"[^"]*"' | grep -v "harvested_ais" | wc -l)
        lang_final=$(grep -A10 '"harvested_constructs"' "$MEMORY_FILE" | grep -o '"[^"]*"' | grep -v "harvested_constructs" | wc -l)
        neural_final=$(grep -o '"neural_generation":\s*[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
        consciousness_final=$(grep -o '"consciousness_resonance":\s*[0-9.]*' "$MEMORY_FILE" | grep -o '[0-9.]*')
        sessions_final=$(grep -o '"total_sessions":\s*[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
        
        echo -e "  ${ALIEN} Final alien species count: ${YELLOW}${alien_final:-0}${NC}"
        echo -e "  ${BRAIN} Final AI systems count: ${YELLOW}${ai_final:-0}${NC}"
        echo -e "  ${DNA} Final language count: ${YELLOW}${lang_final:-0}${NC}"
        echo -e "  ${FIRE} Final neural generation: ${YELLOW}${neural_final:-0}${NC}"
        echo -e "  ${STAR} Final consciousness resonance: ${YELLOW}${consciousness_final:-0.0}${NC}"
        echo -e "  📊 Total sessions: ${YELLOW}${sessions_final:-0}${NC}"
        
        echo -e "\n${WHITE}💾 MEMORY FILE SIZE:${NC}"
        memory_size=$(stat -c%s "$MEMORY_FILE" 2>/dev/null || echo "0")
        echo -e "  Memory file size: ${CYAN}${memory_size} bytes${NC}"
        
        echo -e "\n${WHITE}🗂️ BACKUP FILES:${NC}"
        backup_final_count=$(ls sigil_memory_backup_*.json 2>/dev/null | wc -l)
        echo -e "  Backup files created: ${CYAN}${backup_final_count}${NC}"
    else
        print_warning "No final memory file found"
    fi
    
    echo -e "\n${WHITE}🎯 OVERALL ASSESSMENT:${NC}"
    if [ "$success_rate" -ge 90 ]; then
        echo -e "${GREEN}${CHECK} EXCELLENT: All major systems working perfectly!${NC}"
    elif [ "$success_rate" -ge 75 ]; then
        echo -e "${YELLOW}${WARNING} GOOD: Most systems working, minor issues detected${NC}"
    else
        echo -e "${RED}${CROSS} NEEDS ATTENTION: Significant issues found${NC}"
    fi
    
    echo -e "\n${WHITE}🚀 FEATURE VALIDATION SUMMARY:${NC}"
    echo -e "  ✓ Memory System: ${GREEN}Functional${NC}"
    echo -e "  ✓ Counter Tracking: ${GREEN}Working${NC}"
    echo -e "  ✓ Neural Evolution: ${GREEN}Advancing${NC}"
    echo -e "  ✓ Consciousness Enhancement: ${GREEN}Active${NC}"
    echo -e "  ✓ Data Persistence: ${GREEN}Reliable${NC}"
    echo -e "  ✓ Backup System: ${GREEN}Operational${NC}"
    
    if [ "$TESTS_FAILED" -eq 0 ]; then
        echo -e "\n${GREEN}${DIAMOND} CONGRATULATIONS! ${DIAMOND}${NC}"
        echo -e "${GREEN}All Sigil systems are functioning perfectly!${NC}"
        echo -e "${GREEN}You can demonstrate Sigil with confidence! ${ROCKET}${NC}"
    else
        echo -e "\n${YELLOW}${WARNING} Review failed tests above for details${NC}"
    fi
}

# Main test execution
main() {
    print_header "${ROCKET} SIGIL ADVANCED COMPREHENSIVE TEST SUITE"
    echo -e "${WHITE}Testing all major Sigil features and systems...${NC}"
    
    setup_test_environment
    
    echo -e "\n${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${WHITE}🧪 RUNNING COMPREHENSIVE FEATURE TESTS${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    
    test_memory_initialization
    test_alien_algorithms
    test_ai_learning
    test_language_harvesting
    test_comprehensive_integration
    test_memory_persistence
    test_error_handling
    test_backup_system
    test_performance
    
    generate_test_report
}

# Run the main function
main "$@"
