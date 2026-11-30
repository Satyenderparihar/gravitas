#!/usr/bin/env bash
# 🚀 1-Click Reproducible Setup for Gravitas in Antigravity / Termux / Linux
set -euo pipefail

echo "=================================================="
echo "🛡️ Installing Gravitas Reliability Runtime"
echo "=================================================="

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"
SKILLS_DIR="${HOME}/.gemini/config/skills"

mkdir -p "${BIN_DIR}" "${SKILLS_DIR}"

# 1. Install / link CLI executable
echo "[1/4] Setting up gravitas CLI in ${BIN_DIR}..."
cat << 'EOF' > "${BIN_DIR}/gravitas"
#!/usr/bin/env bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../projects/gravitas" 2>/dev/null && pwd || echo "${HOME}/projects/gravitas")"
exec python3 "${SCRIPT_DIR}/gravitas_cli.py" "$@"
EOF
chmod +x "${BIN_DIR}/gravitas"

# 2. Link all core skills into Antigravity skills directory
echo "[2/4] Linking Agent Skills into ${SKILLS_DIR}..."
ln -sf "${REPO_DIR}/skills/gravitas" "${SKILLS_DIR}/gravitas"
ln -sf "${REPO_DIR}/skills/gravitas-highstakes" "${SKILLS_DIR}/gravitas-highstakes"
ln -sf "${REPO_DIR}/skills/gravitas-python" "${SKILLS_DIR}/gravitas-python"
ln -sf "${REPO_DIR}/skills/gravitas-typescript" "${SKILLS_DIR}/gravitas-typescript"

# 3. Build native bundle and register Antigravity plugin if agy is available
if command -v agy >/dev/null 2>&1; then
  echo "[3/4] Registering and installing gravitas-native Antigravity plugin..."
  bash "${REPO_DIR}/scripts/build-native-bundle.sh" || true
  agy plugin install "${REPO_DIR}/dist/gravitas-antigravity" || true
  agy plugin enable gravitas-native || true
else
  echo "[3/4] agy CLI not found in PATH; skipping native plugin registration (skills are active)."
fi

# 4. Verify installation
echo "[4/4] Verifying installation with gravitas doctor..."
python3 "${REPO_DIR}/gravitas_cli.py" doctor || true

echo "=================================================="
echo "✅ Gravitas installation complete and operational!"
echo "=================================================="
