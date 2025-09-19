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
