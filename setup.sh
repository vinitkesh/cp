#!/bin/bash
# ===========================================
# 📦 Competitive Programming CLI Setup Script
# ===========================================
# This script:
# 1. Makes scripts in ./scripts executable
# 2. Installs `cprun` as a global CLI command (runs run.sh)
# 3. Prompts user to rurn other scripts with cprun <script>
# 4. Ensures proper permissions
# ===========================================

set -e

# Require sudo for installation to /usr/local/bin
if [ "$EUID" -ne 0 ]; then
    echo "❌ Please run as root (sudo ./setup.sh)"
    exit 1
fi

# Ensure scripts folder exists
if [ ! -d "./scripts" ]; then
    echo "❌ scripts folder not found. Run this from the repo root."
    exit 1
fi

echo "🔧 Making scripts executable..."
chmod +x ./scripts/*.sh

# Install main cprun command (alias for run.sh)
echo "📥 Installing cprun CLI command..."
touch /usr/local/bin/cprun
cp ./scripts/run.sh /usr/local/bin/cprun
chmod +x /usr/local/bin/cprun

# sucess
echo "✅ Setup complete!"
echo "You can now use commands like:"
echo "  • cprun problems/2034/A v1 input.txt output.txt"
echo "  • cprun build"
echo "  • cprun save"
echo "  • cprun test"
echo "  • cprun clear"
echo "For more details, refer to the README.md file."
