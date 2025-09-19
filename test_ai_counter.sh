#!/bin/bash

echo "🧪 TESTING AI LEARNING COUNTER..."

# Start sigil and send commands
{
    echo "ailearn interact ChatGPT"
    sleep 1
    echo "quit"
} | timeout 15 ./target/release/sigil

echo "🔍 CHECKING AI HARVESTING RESULT:"
if [ -f sigil_memory.json ]; then
    echo "🤖 Harvested AIs:"
    cat sigil_memory.json | grep -A3 "harvested_ais"
fi
