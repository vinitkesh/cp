#!/bin/bash
# ===========================================
# Setup Competitive Programming CLI
# ===========================================

set -e

# Require sudo for installation to /usr/local/bin
if [[ "$EUID" -ne 0 ]]; then
    echo "❌ Please run as root: sudo ./setup.sh"
    exit 1
fi

# Ensure scripts folder exists
if [[ ! -d "./scripts" ]]; then
    echo "❌ scripts folder not found. Run this from repo root."
    exit 1
fi

echo "🔧 Making scripts executable..."
chmod +x ./scripts/*.sh
chmod +x ./run.sh

# Create wrapper in /usr/local/bin
echo "📥 Installing cprun CLI globally..."

WRAPPER_PATH="/usr/local/bin/cprun"

cat <<EOF > "$WRAPPER_PATH"
#!/bin/bash
# Wrapper to call CLI from repo
REPO_PATH="$(cd "$(dirname "\${BASH_SOURCE[0]}")/.." && pwd)/cp"
bash "\$REPO_PATH/run.sh" "\$@"
EOF

chmod +x "$WRAPPER_PATH"

echo "✅ Setup complete!"
echo "You can now run commands like:"
echo "  cprun build"
echo "  cprun run contest/A.cpp contest/input.txt contest/output.txt"
echo "  cprun test"
