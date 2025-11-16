export TAILON_WEB_SERVER_ROOT=${TAILON_WEB_SERVER_ROOT:-/}
export TAILON_FOLLOW_NAMES=${TAILON_FOLLOW_NAMES:-false}
export TAILON_TAIL_LINES=${TAILON_TAIL_LINES:-100}
export TAILON_WRAP_LINES=${TAILON_WRAP_LINES:-true}
export TAILON_USERNAME=${TAILON_USERNAME:-admin}
export TAILON_PASSWORD=${TAILON_PASSWORD:-admin}
export TAILON_FILE_MASK=${TAILON_FILE_MASK:-*}

echo "[INFO] Updating environment variables"
envsubst < tailon-config.yml > config.yml

echo "[INFO] Running tailon"
tailon -c ./config.yml
