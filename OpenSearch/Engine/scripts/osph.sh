#!/usr/bin/env bash
set -euo pipefail

# -----------------------------
# Resolve paths safely
# -----------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

ENV_FILE="$(realpath "$SCRIPT_DIR/../../../+env")"
USERS_FILE="$(realpath "$SCRIPT_DIR/../cfg/opensearch-security/internal_users.yml")"

echo "ENV file   : $ENV_FILE"
echo "TARGET file: $USERS_FILE"


# -----------------------------
# Ensure global zxcvbn
# -----------------------------
if ! npm list -g zxcvbn >/dev/null 2>&1; then
    echo "Installing zxcvbn globally..."
    npm install -g zxcvbn >/dev/null
fi


# -----------------------------
# Locate global node modules
# -----------------------------
NPM_ROOT="$(npm root -g)"
export NODE_PATH="$NPM_ROOT"

echo "Using global NODE_PATH: $NODE_PATH"


# -----------------------------
# Ensure helper script exists
# -----------------------------
HELPER_DIR="$SCRIPT_DIR/.tools"
HELPER_FILE="$HELPER_DIR/zxcvbn-check.js"

mkdir -p "$HELPER_DIR"

if [ ! -f "$HELPER_FILE" ]; then

cat > "$HELPER_FILE" <<'EOF'
const zxcvbn = require('zxcvbn');

let input = '';

process.stdin.setEncoding('utf8');

process.stdin.on('data', chunk => input += chunk);

process.stdin.on('end', () => {
    const result = zxcvbn(input.trim());
    process.stdout.write(result.score.toString());
});
EOF

fi


# -----------------------------
# Read password from .env
# -----------------------------
PASSWORD_LINE=$(grep '^OS_EG_PWD=' "$ENV_FILE" | head -1 || true)

if [ -z "$PASSWORD_LINE" ]; then
    echo "OS_EG_PWD not found"
    exit 1
fi


PASSWORD="${PASSWORD_LINE#*=}"
PASSWORD="$(echo "$PASSWORD" | xargs)"


# remove optional quotes
PASSWORD="${PASSWORD%\"}"
PASSWORD="${PASSWORD#\"}"
PASSWORD="${PASSWORD%\'}"
PASSWORD="${PASSWORD#\'}"


# -----------------------------
# Validate password strength
# -----------------------------
SCORE=$(echo -n "$PASSWORD" | NODE_PATH="$NODE_PATH" node "$HELPER_FILE")

echo "Password strength score: $SCORE"

if [ "$SCORE" -ne 4 ]; then
    echo "Password too weak (zxcvbn score: $SCORE)"
    exit 1
fi


echo "Generating OpenSearch password hash..."


# -----------------------------
# Generate hash
# -----------------------------
HASH=$(
docker run --rm \
  opensearchproject/opensearch:latest \
  /usr/share/opensearch/plugins/opensearch-security/tools/hash.sh \
  -p "$PASSWORD"
)


if [ -z "$HASH" ]; then
    echo "Failed to generate password hash"
    exit 1
fi

HASH="$(echo "$HASH" | tr -d '\r\n')"

echo "Generated hash successfully."


# -----------------------------
# Read YAML
# -----------------------------
CURRENT_HASH=$(grep -E '^[[:space:]]*hash:' "$USERS_FILE" | head -1 | sed 's/.*hash:[[:space:]]*//')


if [ -z "$CURRENT_HASH" ]; then
    echo "admin.hash not found in YAML"
    exit 1
fi


echo "Current hash: $CURRENT_HASH"
echo "New hash: $HASH"


# -----------------------------
# Replace ONLY hash line
# -----------------------------
TMP_FILE=$(mktemp)

sed -E \
"s|^([[:space:]]*hash:[[:space:]]*).*$|\1$HASH|" \
"$USERS_FILE" > "$TMP_FILE"


mv "$TMP_FILE" "$USERS_FILE"


# -----------------------------
# Verify in memory
# -----------------------------
WRITTEN_HASH=$(grep -E '^[[:space:]]*hash:' "$USERS_FILE" | head -1 | sed 's/.*hash:[[:space:]]*//')


if [[ ! "$WRITTEN_HASH" =~ ^\$2y\$|^\$argon2|^\$bcrypt ]]; then
    echo "Corrupted hash detected: $WRITTEN_HASH"
    exit 1
fi


if [ "$WRITTEN_HASH" != "$HASH" ]; then
    echo "Hash mismatch"
    echo "Expected: $HASH"
    echo "Found   : $WRITTEN_HASH"
    exit 1
fi


# -----------------------------
# Final status
# -----------------------------
if [ "$CURRENT_HASH" = "$HASH" ]; then
    echo "Hash already up to date."
else
    echo "Hash updated successfully."
fi