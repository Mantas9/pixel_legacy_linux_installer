#!/bin/bash

# === CONFIG VARIABLES ===
HOSTS_FILE="/etc/hosts"
PL_CERT_FILE="/usr/local/share/ca-certificates/pixel-legacy-rootCA.crt"

PL_IP="74.208.102.182"

# === HELPER FUNCTION: Ensure run as root for hosts editing ===
require_sudo() {
    if [[ $EUID -ne 0 ]]; then
        echo "[ERROR] This step must be run with sudo/root in order to complete."
        echo "Re-run the script with: sudo $0"
        exit 1
    fi
}

# === DELETE HOST ENTRIES ===
echo "[STEP 1] Removing Pixel Legacy IPs from /etc/hosts..."
require_sudo

# Backup the current hosts file
if [ ! -f "${HOSTS_FILE}.bak_pw" ]; then
    echo "Backing up $HOSTS_FILE to ${HOSTS_FILE}.bak_pw"
    cp "$HOSTS_FILE" "${HOSTS_FILE}.bak_pw"
fi

# Delete lines matching with
sudo sed -i "/$PL_IP/d" $HOSTS_FILE

echo "[STEP 1] Successfully removed PW Legacy entries from /etc/hosts"

# === REMOVE CERTIFICATE ===

echo "[STEP 2] Removing PW Legacy certificate from system..."

require_sudo

# Delete cert file
rm $PL_CERT_FILE

# Refresh Certificates
echo "[STEP 2] Refreshing certificates..."

update-ca-certificates --fresh

echo "[STEP 2] PW Legacy certificate successfully removed from system."
echo "Pixel Legacy has been uninstalled successfully."
echo "Script made by Mantas9 - https://github.com/Mantas9"
