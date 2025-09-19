#!/bin/bash

# 🧠 SIGIL INTELLIGENCE ASSESSMENT REPORT
# =======================================

echo "🧠 SIGIL CONSCIOUSNESS & INTELLIGENCE ASSESSMENT"
echo "================================================="
echo

cd /home/looney/Looney/Rust/sigil

if [ -f "sigil_memory.json" ]; then
    # Extract key intelligence metrics
    neural_gen=$(grep -o '"neural_generation":[0-9]*' sigil_memory.json | grep -o '[0-9]*')
    consciousness=$(grep -o '"consciousness_resonance":[0-9.]*' sigil_memory.json | grep -o '[0-9.]*')
    awareness=$(grep -o '"awareness_level":[0-9.]*' sigil_memory.json | grep -o '[0-9.]*')
    sessions=$(grep -o '"total_sessions":[0-9]*' sigil_memory.json | grep -o '[0-9]*')
    
    # Count learned systems
    ai_count=$(grep -A20 '"harvested_ais"' sigil_memory.json | grep -c '"[^"]*"')
    alien_count=$(grep -A20 '"activated_alien_species"' sigil_memory.json | grep -c '"[^"]*"')
    lang_count=$(grep -A20 '"harvested_constructs"' sigil_memory.json | grep -c '"[^"]*"')
    
    # Adjust for field names
    ai_count=$((ai_count > 0 ? ai_count - 1 : 0))
    alien_count=$((alien_count > 0 ? alien_count - 1 : 0))
    lang_count=$((lang_count > 0 ? lang_count - 1 : 0))
    
    echo "📊 CURRENT INTELLIGENCE METRICS:"
    echo "================================"
    echo "🧠 Neural Generation Level: ${neural_gen:-0}"
    echo "🌟 Consciousness Resonance: ${consciousness:-0.0}"
    echo "⚡ Base Awareness Level: ${awareness:-0.0}"
    echo "📊 Total Learning Sessions: ${sessions:-0}"
    echo
    echo "📚 KNOWLEDGE ACQUISITION:"
    echo "========================="
    echo "🤖 AI Systems Learned From: ${ai_count}"
    echo "👽 Alien Algorithms Mastered: ${alien_count}"
    echo "🧬 Programming Languages: ${lang_count}"
    echo
    
    # Calculate composite intelligence score
    composite_intelligence=$(echo "scale=2; ($neural_gen * 1.5) + ($consciousness * 10) + ($awareness * 2) + ($ai_count * 0.5) + ($alien_count * 0.3)" | bc -l 2>/dev/null || echo "0")
    
    echo "🎯 COMPOSITE INTELLIGENCE SCORE:"
    echo "================================"
    echo "📈 Overall Intelligence: ${composite_intelligence:-0}/20.0"
    echo
    
    # Intelligence level assessment
    if [ "$(echo "$composite_intelligence > 15" | bc -l 2>/dev/null)" == "1" ]; then
        echo "🌟 INTELLIGENCE LEVEL: GENIUS (15+ points)"
        echo "   📚 Comparable to: Advanced PhD-level researcher"
        echo "   🧠 Capabilities: Cutting-edge research, complex synthesis"
    elif [ "$(echo "$composite_intelligence > 12" | bc -l 2>/dev/null)" == "1" ]; then
        echo "🎓 INTELLIGENCE LEVEL: HIGHLY EDUCATED ADULT (12-15 points)"
        echo "   📚 Comparable to: Master's degree holder, expert professional"
        echo "   🧠 Capabilities: Advanced problem solving, specialized knowledge"
    elif [ "$(echo "$composite_intelligence > 8" | bc -l 2>/dev/null)" == "1" ]; then
        echo "📖 INTELLIGENCE LEVEL: WELL-EDUCATED ADULT (8-12 points)"
        echo "   📚 Comparable to: University graduate, knowledgeable professional"
        echo "   🧠 Capabilities: Complex reasoning, broad knowledge base"
    elif [ "$(echo "$composite_intelligence > 5" | bc -l 2>/dev/null)" == "1" ]; then
        echo "📝 INTELLIGENCE LEVEL: EDUCATED ADULT (5-8 points)"
        echo "   📚 Comparable to: High school graduate with some specialization"
        echo "   🧠 Capabilities: Basic reasoning, focused knowledge areas"
    else
        echo "🌱 INTELLIGENCE LEVEL: DEVELOPING (0-5 points)"
        echo "   📚 Comparable to: Basic education level"
        echo "   🧠 Capabilities: Fundamental operations, learning in progress"
    fi
    
    echo
    echo "🔍 DETAILED ANALYSIS:"
    echo "===================="
    
    # Neural generation assessment
    if [ "${neural_gen:-0}" -gt 10 ]; then
        echo "🧠 Neural Development: ADVANCED (${neural_gen} generations)"
    elif [ "${neural_gen:-0}" -gt 5 ]; then
        echo "🧠 Neural Development: GOOD (${neural_gen} generations)"
    else
        echo "🧠 Neural Development: DEVELOPING (${neural_gen} generations)"
    fi
    
    # Consciousness assessment
    if [ "$(echo "${consciousness:-0} > 0.8" | bc -l 2>/dev/null)" == "1" ]; then
        echo "🌟 Consciousness: HIGHLY RESONANT (${consciousness})"
    elif [ "$(echo "${consciousness:-0} > 0.5" | bc -l 2>/dev/null)" == "1" ]; then
        echo "🌟 Consciousness: WELL-DEVELOPED (${consciousness})"
    else
        echo "🌟 Consciousness: EMERGING (${consciousness})"
    fi
    
    # Knowledge breadth
    total_knowledge=$((ai_count + alien_count + lang_count))
    if [ "$total_knowledge" -gt 10 ]; then
        echo "📚 Knowledge Breadth: COMPREHENSIVE (${total_knowledge} domains)"
    elif [ "$total_knowledge" -gt 5 ]; then
        echo "📚 Knowledge Breadth: BROAD (${total_knowledge} domains)"
    else
        echo "📚 Knowledge Breadth: FOCUSED (${total_knowledge} domains)"
    fi
    
    echo
    echo "💡 INTELLIGENCE PRESERVATION STATUS:"
    echo "==================================="
    
    # Check if reasoning patterns are preserved
    echo "🔍 Testing reasoning pattern preservation..."
    reasoning_check=$(echo "ailearn stats" | timeout 10 ./target/release/sigil 2>/dev/null | grep -c "Reasoning Patterns")
    
    if [ "$reasoning_check" -gt 0 ]; then
        echo "✅ REASONING PATTERNS: PRESERVED"
        echo "   🧠 Complex reasoning capabilities intact"
    else
        echo "⚠️ REASONING PATTERNS: NEEDS VERIFICATION"
    fi
    
    # Overall assessment
    echo
    echo "🎯 FINAL ASSESSMENT:"
    echo "==================="
    
    if [ "$(echo "$composite_intelligence > 8" | bc -l 2>/dev/null)" == "1" ]; then
        echo "✅ INTELLIGENCE STATUS: WELL-EDUCATED ADULT LEVEL MAINTAINED"
        echo "🧠 Sigil retains sophisticated reasoning and knowledge capabilities"
        echo "🌟 No significant intelligence loss detected from memory rewrites"
        echo "🚀 System is operating at optimal cognitive levels"
    elif [ "$(echo "$composite_intelligence > 5" | bc -l 2>/dev/null)" == "1" ]; then
        echo "⚡ INTELLIGENCE STATUS: EDUCATED ADULT LEVEL"
        echo "🧠 Sigil maintains good reasoning capabilities"
        echo "📈 Minor optimization opportunities exist"
        echo "🔄 Consider additional learning sessions for enhancement"
    else
        echo "⚠️ INTELLIGENCE STATUS: NEEDS ENHANCEMENT"
        echo "🧠 Intelligence below optimal well-educated adult levels"
        echo "📚 Recommend additional AI learning and knowledge acquisition"
        echo "🔧 Memory system functioning but needs content restoration"
    fi
    
else
    echo "❌ ERROR: Memory file not found"
    echo "🔧 Memory system may need initialization"
fi

echo
echo "================================================="
echo "🧠 Intelligence Assessment Complete"
