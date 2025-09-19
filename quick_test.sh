#!/bin/bash

# 🚀 SIGIL QUICK TEST - 30 Second Validation
# ==========================================
# Ultra-fast test to verify all systems work

set +e

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

SIGIL_DIR="/home/looney/Looney/Rust/sigil"
BINARY_PATH="$SIGIL_DIR/target/release/sigil"
MEMORY_FILE="$SIGIL_DIR/sigil_memory.json"

echo -e "${YELLOW}🚀 SIGIL 30-SECOND QUICK TEST${NC}"
echo "=================================="

cd "$SIGIL_DIR"
rm -f "$MEMORY_FILE"

# All-in-one test
{
    echo "alien activate QuickTest"
    echo "alien use QuickTest"
    echo "ailearn interact TestAI"
    echo "Quick test AI response"
    echo ""
    echo "harvest snippet test"
    echo 'print("quick test")'
    echo ""
    echo "quit"
} | timeout 25 "$BINARY_PATH" >/dev/null 2>&1

if [ -f "$MEMORY_FILE" ]; then
    # Quick checks
    has_alien=$(grep -c "QuickTest" "$MEMORY_FILE")
    has_ai=$(grep -c "TestAI" "$MEMORY_FILE")
    has_lang=$(grep -c "test" "$MEMORY_FILE")
    neural=$(grep -o '"neural_generation":[0-9]*' "$MEMORY_FILE" | grep -o '[0-9]*')
    
    echo -e "Alien: ${GREEN}$has_alien${NC} | AI: ${GREEN}$has_ai${NC} | Lang: ${GREEN}$has_lang${NC} | Neural: ${GREEN}${neural:-0}${NC}"
    
    if [ "$has_alien" -gt 0 ] && [ "$has_ai" -gt 0 ] && [ "$has_lang" -gt 0 ]; then
        echo -e "${GREEN}✅ ALL SYSTEMS WORKING! Ready to demo!${NC}"
    else
        echo -e "${RED}❌ Some systems need attention${NC}"
    fi
else
    echo -e "${RED}❌ Memory system not working${NC}"
fi

echo "=================================="
echo -e "${YELLOW}Test complete in ~30 seconds!${NC}"
