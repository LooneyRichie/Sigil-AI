#!/bin/bash
# Termux Build Script for Sigil - Optimized for Android/Mobile
echo "🚀 BUILDING SIGIL FOR TERMUX (Android/Mobile)"
echo "════════════════════════════════════════════"

# Check if we're in Termux
if [ ! -z "$PREFIX" ]; then
    echo "✅ Termux environment detected"
    echo "📱 Android optimizations will be applied"
else
    echo "⚠️  Not in Termux, but building with mobile optimizations"
fi

# Create mobile-optimized Cargo.toml if it doesn't exist
if [ ! -f "Cargo.mobile.toml" ]; then
    echo "📦 Creating mobile-optimized Cargo configuration..."
    cat > Cargo.mobile.toml << 'EOF'
[package]
name = "sigil"
version = "0.1.0"
edition = "2021"

[dependencies]
regex = { version = "1.10", default-features = false }
rand = { version = "0.8", default-features = false, features = ["small_rng"] }
serde = { version = "1.0", features = ["derive"], default-features = false }
serde_json = { version = "1.0", default-features = false }
chrono = { version = "0.4", features = ["serde"], default-features = false }

[profile.release]
# Optimize for size and efficiency on mobile devices
opt-level = "s"          # Optimize for size
lto = true               # Link-time optimization
codegen-units = 1        # Better optimization
panic = "abort"          # Smaller binary size
strip = true             # Strip symbols

[profile.dev]
# Development profile optimized for mobile
opt-level = 1            # Some optimization for better performance
debug = 1                # Reduced debug info for smaller size
incremental = false      # Faster clean builds
EOF
    echo "✅ Mobile configuration created"
fi

# Set mobile-friendly environment variables
export CARGO_PROFILE_RELEASE_LTO=true
export CARGO_PROFILE_RELEASE_OPT_LEVEL=s
export CARGO_PROFILE_RELEASE_PANIC=abort
export CARGO_PROFILE_RELEASE_STRIP=true

# Build with mobile optimizations
echo "🔨 Building Sigil with mobile optimizations..."
if cargo build --release --manifest-path Cargo_termux.toml; then
    echo "✅ Sigil built successfully for mobile!"
    echo ""
    echo "📱 MOBILE BUILD COMPLETE!"
    echo "═══════════════════════════"
    
    # Check binary size
    if [ -f "target/release/sigil" ]; then
        SIZE=$(du -h target/release/sigil | cut -f1)
        echo "📦 Binary size: $SIZE"
        echo "📍 Location: target/release/sigil"
        
        # Create a mobile-friendly startup script
        cat > run_sigil.sh << 'EOF'
#!/bin/bash
# Sigil Mobile Launcher
echo "🚀 Starting Sigil AI System (Mobile Optimized)"
echo "📱 Designed for Termux/Android environments"
echo ""

# Set mobile-friendly memory limits
export SIGIL_MOBILE_MODE=1
export SIGIL_BACKUP_INTERVAL=300  # 5 minutes
export SIGIL_MAX_BACKUPS=5        # Keep fewer backups on mobile
export SIGIL_COMPACT_MODE=1       # Enable memory compaction

# Check available memory and adjust accordingly
AVAILABLE_MEM=$(free -m 2>/dev/null | awk 'NR==2{print $7}' || echo "1024")
if [ "$AVAILABLE_MEM" -lt 512 ]; then
    echo "📱 Low memory detected ($AVAILABLE_MEM MB), enabling conservation mode"
    export SIGIL_CONSERVATION_MODE=1
fi

# Launch Sigil
./target/release/sigil "$@"
EOF
        chmod +x run_sigil.sh
        echo "🚀 Mobile launcher created: ./run_sigil.sh"
        
        # Create Termux installation script
        cat > install_termux.sh << 'EOF'
#!/bin/bash
# Termux Installation Script for Sigil
echo "📱 INSTALLING SIGIL IN TERMUX"
echo "═══════════════════════════════"

# Install required packages
pkg update
pkg install rust git

# Create Sigil directory
mkdir -p $HOME/sigil
cp target/release/sigil $HOME/sigil/
cp run_sigil.sh $HOME/sigil/
cp README.md $HOME/sigil/ 2>/dev/null || echo "README.md not found, will be created"

# Create desktop shortcut (if supported)
if [ -d "$HOME/.shortcuts" ]; then
    cat > $HOME/.shortcuts/sigil << 'SHORTCUT'
#!/bin/bash
cd $HOME/sigil && ./run_sigil.sh
SHORTCUT
    chmod +x $HOME/.shortcuts/sigil
    echo "🔗 Desktop shortcut created"
fi

# Add to PATH
if ! grep -q "sigil" $HOME/.bashrc; then
    echo 'export PATH="$HOME/sigil:$PATH"' >> $HOME/.bashrc
    echo "✅ Added Sigil to PATH"
fi

echo ""
echo "✅ TERMUX INSTALLATION COMPLETE!"
echo "🚀 Run 'sigil' from anywhere or use the desktop shortcut"
echo "📚 Check $HOME/sigil/README.md for documentation"
EOF
        chmod +x install_termux.sh
        echo "📦 Termux installer created: ./install_termux.sh"
        
        echo ""
        echo "🎯 NEXT STEPS FOR TERMUX:"
        echo "1. Run: ./install_termux.sh (if in Termux)"
        echo "2. Or manually copy target/release/sigil to your device"
        echo "3. Run: ./run_sigil.sh to start Sigil"
        echo ""
        echo "📱 MOBILE FEATURES ENABLED:"
        echo "• Optimized memory usage"
        echo "• Efficient backup system"
        echo "• Battery-friendly operations"
        echo "• Compact storage mode"
        echo "• Android filesystem compatibility"
    else
        echo "❌ Binary not found at expected location"
    fi
else
    echo "❌ Build failed"
    exit 1
fi
