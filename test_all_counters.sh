#!/bin/bash

echo "🧪 TESTING ALL COUNTER SYSTEMS..."

echo "
ai analyze ChatGPT
harvest snippet rust
fn main() {
    println!(\"Hello Rust!\");
}

quit
" | ./target/release/sigil

echo "🔍 FINAL MEMORY STATE:"
if [ -f sigil_memory.json ]; then
    echo "👽 Activated alien species:" 
    cat sigil_memory.json | grep -A1 "activated_alien_species" | tail -1
    echo "🤖 Harvested AIs:"
    cat sigil_memory.json | grep -A1 "harvested_ais" | tail -1  
    echo "🧬 Harvested constructs:"
    cat sigil_memory.json | grep -A1 "harvested_constructs" | tail -1
fi
