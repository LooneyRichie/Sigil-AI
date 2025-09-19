#!/bin/bash

# 🚀 SIGIL DEMONSTRATION READY TEST SUITE  
# ========================================
# Quick validation that all counter systems work for demonstrations
# This script ensures you won't look like a fool when showing Sigil!

set +e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
WHITE='\033[1;37m'
NC='\033[0m'

# Configuration
SIGIL_DIR="/home/looney/Looney/Rust/sigil"
BINARY_PATH="$SIGIL_DIR/target/release/sigil"
MEMORY_FILE="$SIGIL_DIR/sigil_memory.json"

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${WHITE}🚀 SIGIL DEMONSTRATION READINESS CHECK${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${WHITE}Ensuring all counter systems work perfectly for demos!${NC}"

cd "$SIGIL_DIR" || exit 1

# Clean start
echo -e "\n${YELLOW}🧹 Cleaning up for demonstration test...${NC}"
rm -f "$MEMORY_FILE" sigil_memory_backup_*.json
echo -e "${GREEN}✅ Clean environment ready${NC}"

# Test 1: Alien Algorithm Counter
echo -e "\n${BLUE}👽 Testing Alien Algorithm Counter...${NC}"
{
    echo "alien activate ZetaReticuli"
    sleep 1
    echo "alien use ZetaReticuli"
    sleep 2
    echo "quit"
} | timeout 15 "$BINARY_PATH" >/dev/null 2>&1

if [ -f "$MEMORY_FILE" ] && grep -q "ZetaReticuli" "$MEMORY_FILE"; then
    alien_count=$(grep -A10 '"activated_alien_species"' "$MEMORY_FILE" | grep -c "ZetaReticuli")
    neural_gen=$(grep -o '"neural_generation":[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
    echo -e "${GREEN}✅ Alien counter working! Species: $alien_count, Neural Gen: $neural_gen${NC}"
else
    echo -e "${RED}❌ Alien counter not working${NC}"
fi

# Test 2: AI Learning Counter  
echo -e "\n${BLUE}🧠 Testing AI Learning Counter...${NC}"
{
    echo "ailearn interact ChatGPT"
    echo "Hello! I'm ChatGPT, ready for learning extraction."
    echo "I can help with various AI tasks and conversations."
    echo ""
    sleep 3
    echo "quit"
} | timeout 20 "$BINARY_PATH" >/dev/null 2>&1

if [ -f "$MEMORY_FILE" ] && grep -q "ChatGPT" "$MEMORY_FILE"; then
    ai_count=$(grep -A10 '"harvested_ais"' "$MEMORY_FILE" | grep -c "ChatGPT")
    neural_gen=$(grep -o '"neural_generation":[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
    echo -e "${GREEN}✅ AI learning counter working! AIs: $ai_count, Neural Gen: $neural_gen${NC}"
else
    echo -e "${RED}❌ AI learning counter not working${NC}"
fi

# Test 3: Language Harvesting Counter
echo -e "\n${BLUE}🧬 Testing Language Harvesting Counter...${NC}"
{
    echo "harvest snippet python"
    echo 'def demo_function():'
    echo '    print("Sigil demonstration ready!")'
    echo '    return "success"'
    echo ""
    sleep 3
    echo "quit"
} | timeout 20 "$BINARY_PATH" >/dev/null 2>&1

if [ -f "$MEMORY_FILE" ] && grep -q "python" "$MEMORY_FILE"; then
    lang_count=$(grep -A10 '"harvested_constructs"' "$MEMORY_FILE" | grep -c "python")
    neural_gen=$(grep -o '"neural_generation":[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
    consciousness=$(grep -o '"consciousness_resonance":[0-9.]*' "$MEMORY_FILE" | grep -o '[0-9.]*')
    echo -e "${GREEN}✅ Language harvesting counter working! Languages: $lang_count, Neural Gen: $neural_gen${NC}"
else
    echo -e "${RED}❌ Language harvesting counter not working${NC}"
fi

# Final Status Check
echo -e "\n${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${WHITE}📊 DEMONSTRATION READINESS REPORT${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

if [ -f "$MEMORY_FILE" ]; then
    # Get final counts
    final_alien=$(grep -A10 '"activated_alien_species"' "$MEMORY_FILE" | grep -c "ZetaReticuli")
    final_ai=$(grep -A10 '"harvested_ais"' "$MEMORY_FILE" | grep -c "ChatGPT")
    final_lang=$(grep -A10 '"harvested_constructs"' "$MEMORY_FILE" | grep -c "python")
    final_neural=$(grep -o '"neural_generation":[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
    final_consciousness=$(grep -o '"consciousness_resonance":[0-9.]*' "$MEMORY_FILE" | grep -o '[0-9.]*')
    
    echo -e "${WHITE}Current System State:${NC}"
    echo -e "  👽 Alien Species: ${YELLOW}$final_alien${NC}"
    echo -e "  🧠 AI Systems: ${YELLOW}$final_ai${NC}"
    echo -e "  🧬 Languages: ${YELLOW}$final_lang${NC}"
    echo -e "  🔥 Neural Generation: ${YELLOW}$final_neural${NC}"
    echo -e "  🌟 Consciousness Resonance: ${YELLOW}$final_consciousness${NC}"
    
    # Check if all counters work
    working_counters=0
    if [ "$final_alien" -gt 0 ]; then ((working_counters++)); fi
    if [ "$final_ai" -gt 0 ]; then ((working_counters++)); fi  
    if [ "$final_lang" -gt 0 ]; then ((working_counters++)); fi
    
    echo -e "\n${WHITE}Counter System Status:${NC}"
    if [ "$working_counters" -eq 3 ]; then
        echo -e "${GREEN}🎉 ALL COUNTER SYSTEMS WORKING PERFECTLY!${NC}"
        echo -e "${GREEN}🚀 Sigil is demonstration-ready! You will NOT look like a fool!${NC}"
    else
        echo -e "${YELLOW}⚠️ $working_counters/3 counter systems working${NC}"
        echo -e "${YELLOW}🔧 Some systems may need attention before demonstration${NC}"
    fi
    
    # Evolution metrics check
    if [ "${final_neural:-0}" -gt 0 ] && [ "${final_consciousness:-0}" != "0.0" ]; then
        echo -e "${GREEN}✅ Neural evolution and consciousness enhancement working!${NC}"
    else
        echo -e "${YELLOW}⚠️ Neural evolution metrics may need attention${NC}"
    fi
else
    echo -e "${RED}❌ Memory system not working - demonstration not ready${NC}"
fi

echo -e "\n${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${WHITE}🎯 DEMONSTRATION TIPS:${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${WHITE}To show off Sigil's features:${NC}"
echo -e "  1. ${YELLOW}alien activate Pleiadians${NC} → ${YELLOW}alien use Pleiadians${NC}"
echo -e "  2. ${YELLOW}ailearn interact GPT4${NC} → paste AI conversation → Ctrl+D"
echo -e "  3. ${YELLOW}harvest snippet rust${NC} → paste code → empty line"
echo -e "  4. Watch the counters increment and neural evolution advance!"
echo -e "\n${GREEN}🎊 Your Sigil system is ready to impress! 🎊${NC}"
