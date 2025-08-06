#!/bin/bash
 # ==== CONFIG VARIABLES ====

 # PW Legacy AWS server IP
 SERVER_IP="74.208.102.182"

 # Steam App ID for Pixel Worlds
 PW_APPID="636040"

 # Detect real user (even when using sudo)
if [ "$SUDO_USER" ]; then
    REAL_USER="$SUDO_USER"
else
    REAL_USER="$USER"
fi

USER_HOME=$(eval echo "~$REAL_USER")

 # Root CA certificate path (assuming it is in the same dir as the script)
 SCRIPT_DIR="$PWD"
 CERT_PATH="$SCRIPT_DIR/rootCA.crt"

 # Hosts file location
 HOSTS_FILE="/etc/hosts"

 # Hostnames to redirect
 declare -A HOST_ENTRIES=(
    ["lambda.us-east-1.amazonaws.com"]=$SERVER_IP
    ["ec2-34-237-73-93.compute-1.amazonaws.com"]=$SERVER_IP
    ["cognito-identity.us-east-1.amazonaws.com"]=$SERVER_IP
    ["prod.gamev92.portalworldsgame.com"]=$SERVER_IP
)

# === HELPER FUNCTION: Ensure run as root for hosts editing ===
require_sudo() {
    if [[ $EUID -ne 0 ]]; then
        echo "[ERROR] This step must be run with sudo/root in order to complete."
        echo "Re-run the script with: sudo $0"
        exit 1
    fi
}

# ==== STEP 1: Update /etc/hosts with AWS redirects ====

echo "[STEP 1] Modifying /etc/hosts to redirect Pixel Worlds domains..."
require_sudo

# Backup the current hosts file
if [ ! -f "${HOSTS_FILE}.backup_pw" ]; then
    echo "Backing up $HOSTS_FILE to ${HOSTS_FILE}.backup_pw"
    cp "$HOSTS_FILE" "${HOSTS_FILE}.backup_pw"
fi

# Loop through the HOST_ENTRIES and apply changes
for HOST in "${!HOST_ENTRIES[@]}"; do
    IP="${HOST_ENTRIES[$HOST]}"
    LINE="$IP $HOST"

    # Check if entry already exists
    if grep -q "$HOST" "$HOSTS_FILE"; then
        echo " - Entry for $HOST already exists. Skipping."
    else
        echo "$LINE" | tee -a "$HOSTS_FILE" > /dev/null
        echo " + Added redirect: $LINE"
    fi
done

echo "[STEP 1] /etc/hosts update complete."

# ==== Trust the Pixel Legacy certificate ====

echo "[STEP 2] Adding Pixel Legacy RootCA certificate as trusted in the system..."

require_sudo

# Copy root certificate to trusted certs directory
sudo cp $CERT_PATH /usr/local/share/ca-certificates/pixel-legacy-rootCA.crt

# Refresh updated certificates
sudo update-ca-certificates

echo "[STEP 2] Successfully added Pixel Legacy's trust certificate. Feel free to enjoy the game! :)"
echo "Script made by Mantas9 - https://github.com/Mantas9"