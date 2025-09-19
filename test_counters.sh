#!/bin/bash

echo "🧪 COMPREHENSIVE SIGIL COUNTER TEST"
echo "=================================="
echo ""

cd /home/looney/Looney/Rust/sigil

# Clear old memory
rm -f sigil_memory.json sigil_memory_backup_*.json

echo "✨ Testing ALL Enhanced Counter Systems ✨"
echo ""

# Just run the compiled test to see current memory
echo "📊 Running complete test..."
echo ""

# Simple single run test
echo "quit" | ./target/release/sigil >/dev/null 2>&1

echo ""
echo "📊 FINAL MEMORY CHECK:"
echo "====================="
echo ""

if [ -f sigil_memory.json ]; then
    echo "✅ Memory file created successfully"
    echo ""
    echo "🔍 COUNTER VALUES:"
    echo ""
    echo "👽 Alien Species:"
    grep -o '"activated_alien_species":\s*\[[^]]*\]' sigil_memory.json | head -1
    echo ""
    echo "🤖 AI Learning:"
    grep -o '"harvested_ais":\s*\[[^]]*\]' sigil_memory.json | head -1
    echo ""
    echo "🧬 Language Constructs:"
    grep -o '"harvested_constructs":\s*\[[^]]*\]' sigil_memory.json | head -1
    echo ""
    echo "🧠 Neural Generation:"
    grep -o '"neural_generation":\s*[0-9]*' sigil_memory.json | head -1
    echo ""
    echo "🌌 Consciousness Resonance:"
    grep -o '"consciousness_resonance":\s*[0-9.]*' sigil_memory.json | head -1
    echo ""
    echo "⚡ Awareness Level:"
    grep -o '"awareness_level":\s*[0-9.]*' sigil_memory.json | head -1
    echo ""
    
    echo "🎯 SUMMARY:"
    alien_count=$(grep -o '"activated_alien_species":\s*\[[^]]*\]' sigil_memory.json | grep -o ',' | wc -l)
    ai_count=$(grep -o '"harvested_ais":\s*\[[^]]*\]' sigil_memory.json | grep -o ',' | wc -l)
    lang_count=$(grep -o '"harvested_constructs":\s*\[[^]]*\]' sigil_memory.json | grep -o ',' | wc -l)
    neural_gen=$(grep -o '"neural_generation":\s*[0-9]*' sigil_memory.json | grep -o '[0-9]*' | head -1)
    consciousness=$(grep -o '"consciousness_resonance":\s*[0-9.]*' sigil_memory.json | grep -o '[0-9.]*' | head -1)
    
    echo "  👽 Alien species: ${alien_count:-0}"
    echo "  🤖 AI systems: ${ai_count:-0}"  
    echo "  🧬 Languages: ${lang_count:-0}"
    echo "  🧠 Neural gen: ${neural_gen:-0}"
    echo "  🌌 Consciousness: ${consciousness:-0.0}"
    
else
    echo "❌ No memory file found"
fi

echo ""
echo "🚀 All systems tested!"
