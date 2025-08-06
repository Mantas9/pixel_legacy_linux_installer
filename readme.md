# Pixel Legacy on Linux

---

This script/repository is a contribution to the Pixel Legacy project enabling players to enjoy the game on the Linux platform.

---

## Table of contents

- Prerequisites
- Installation via script
- Manual installation
- Uninstalling Pixel Legacy
- Credits

---

## Prerequisites

**Before attempting to connect to Pixel Legacy via this script/guide, please make sure you have the following:**

- Have successfully installed Pixel Worlds on Steam.
- Pixel Worlds launches without any problems (see note below).
- `Git` package installed.

**Note**: in-game you should be able to agree to their EULA and have access to logging in. Naturally, the game should throw a server connection error. If the game does not launch at all, try switching to **Proton v9** or any other stable version via steam _compatibility settings_ or _game properties_ until the game runs.

**Note**: this only works via Steam thanks to its Proton compatibility layer. PW officially never had a Linux release.

---

## Installation via script (Beginner recommended ✅)

Every step here is done via the Terminal

1. Clone this repository into any directory  
   `git clone https://github.com/Mantas9/pixel_legacy_linux_installer.git`
2. Change into the directory created by git  
   `cd pixel_legacy_linux_installer`
3. Run the script as sudo (root)  
   `sudo ./setup.sh`
4. If no errors were thrown, open Pixel worlds and start playing.

---

## Manual Installation (Advanced 🗣)

**Note**: Only do this if you know what you are doing. If done wrong, your network configuration may be damaged/destroyed.

1. Clone this repository into any directory  
   `git clone https://github.com/Mantas9/pixel_legacy_linux_installer.git`
2. Create a backup of your `/etc/hosts` file in case anything goes wrong  
   `sudo cp /etc/hosts /etc/hosts.backup_pw`
3. Modify your hosts file at `/etc/hosts`  
   `sudo nano /etc/hosts`
4. Add these lines to your `/etc/hosts`

```txt
74.208.102.182 prod.gamev92.portalworldsgame.com
74.208.102.182 lambda.us-east-1.amazonaws.com
74.208.102.182 ec2-34-237-73-93.compute-1.amazonaws.com
74.208.102.182 cognito-identity.us-east-1.amazonaws.com
```

5. Copy the Pixel Legacy certificate to the ca-certificates directory (change the certificate path to the one on your device)  
   `sudo cp /path/to/pixel_legacy_linux_installer/rootCA.crt /usr/local/share/ca-certificates/pixel-legacy-rootCA.crt`
6. Refresh certificates  
   `sudo update-ca-certificates`
7. If everything went well, open up Pixel worlds and start playing.

---

## Uninstalling Pixel Legacy

- Uninstall via script: Run the `uninstall.sh` script as superuser  
  `sudo ./uninstall,sh`
- Uninstall Manually:
  1. Remove the Pixel legacy certificate by deleting its file  
     `sudo rm /usr/local/share/ca-certificates/pixel-legacy-rootCA.crt`
  2. Fully refresh your device certificates  
     `sudo update-ca-certificates --fresh`
  3. Create a backup of your `/etc/hosts` in case anything goes wrong  
     `sudo cp /etc/hosts /etc/hosts.backup_pw`
  4. Delete the lines pointing to Pixel Legacy server (see above in manual installation section 4)
  5. Pixel Legacy is wiped off of your system

---

## Credits

These scripts were made by me, Mantas9. If this repository ever gets forked or rebooted, I would appreciate being mentioned as the legacy creator.

Pixel Legacy discord server: [https://discord.com/invite/pixellegacy](https://discord.com/invite/pixellegacy)
