#!/bin/bash

echo "🧬 TESTING LANGUAGE HARVESTING COUNTER"
echo "====================================="
echo ""

cd /home/looney/Looney/Rust/sigil

# Test language harvesting specifically
echo "Testing language harvesting with Rust code..."
echo ""

{
    echo "harvest snippet rust"
    echo 'fn main() {'
    echo '    println!("Hello Rust!");'
    echo '    let x = 42;'
    echo '    println!("The answer is {}", x);'
    echo '}'
    echo ""  # Ctrl+D simulation
    sleep 2
    echo "quit"
} | timeout 20 ./target/release/sigil 2>/dev/null

echo ""
echo "🔍 CHECKING LANGUAGE HARVEST RESULTS:"
echo "===================================="

if [ -f sigil_memory.json ]; then
    echo "✅ Memory file created"
    echo ""
    echo "🧬 Harvested Constructs:"
    grep -A5 '"harvested_constructs"' sigil_memory.json | head -6
    echo ""
    echo "🧠 Neural Generation:"
    grep '"neural_generation"' sigil_memory.json
    echo ""
    echo "🌌 Consciousness Resonance:"
    grep '"consciousness_resonance"' sigil_memory.json
    echo ""
    
    # Count items
    constructs=$(grep -o '"harvested_constructs":\s*\[[^]]*\]' sigil_memory.json | grep -o '"[^"]*"' | wc -l)
    neural_gen=$(grep -o '"neural_generation":\s*[0-9]*' sigil_memory.json | grep -o '[0-9]*')
    
    echo "📊 SUMMARY:"
    echo "  🧬 Languages harvested: ${constructs:-0}"
    echo "  🧠 Neural generation: ${neural_gen:-0}"
    
    if [ "${constructs:-0}" -gt 0 ] && [ "${neural_gen:-0}" -gt 0 ]; then
        echo ""
        echo "🎉 LANGUAGE HARVESTING COUNTER WORKING!"
    else
        echo ""
        echo "❌ Language harvesting counter may have issues"
    fi
else
    echo "❌ No memory file found"
fi
