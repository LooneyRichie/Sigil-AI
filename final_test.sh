#!/bin/bash

echo "🎯 FINAL COMPREHENSIVE COUNTER TEST"
echo "=================================="

# Clean start
rm -f sigil_memory.json sigil_memory_backup_*.json

# Test all systems with proper commands
echo "🧪 Testing all three counter tracking systems..."
{
    echo "alien activate ZetaReticuli"
    echo "alien use ZetaReticuli"
    echo "ailearn interact GPT4"
    echo "Testing conversation with GPT4..."
    echo ""  # Ctrl+D simulation
    echo "harvest snippet python"
    echo "print('Hello Python')"
    echo ""  # Ctrl+D simulation  
    echo "alien status"
    echo "quit"
} | timeout 30 ./target/release/sigil > /dev/null 2>&1

echo "🔍 FINAL RESULTS:"
echo "=================="
if [ -f sigil_memory.json ]; then
    echo "✅ Memory system working"
    
    # Check alien counter
    alien_count=$(cat sigil_memory.json | grep -o '"activated_alien_species":\[[^]]*\]' | grep -o '"[^"]*"' | wc -l)
    echo "👽 Activated alien species: $alien_count (should be 1)"
    
    # Check AI counter  
    ai_count=$(cat sigil_memory.json | grep -o '"harvested_ais":\[[^]]*\]' | grep -o '"[^"]*"' | wc -l)
    echo "🤖 Harvested AIs: $ai_count (should be 1)"
    
    # Check language counter
    lang_count=$(cat sigil_memory.json | grep -o '"harvested_constructs":\[[^]]*\]' | grep -o '"[^"]*"' | wc -l)
    echo "🧬 Harvested constructs: $lang_count (should be 1)"
    
    echo ""
    echo "📊 COUNTER TRACKING STATUS:"
    if [ $alien_count -eq 1 ] && [ $ai_count -eq 1 ] && [ $lang_count -eq 1 ]; then
        echo "🎉 ALL COUNTERS WORKING PERFECTLY!"
        echo "🚀 You can now demonstrate Sigil without embarrassment!"
    else
        echo "⚠️  Some counters need attention"
    fi
else
    echo "❌ Memory file not created"
fi
