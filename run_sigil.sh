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
