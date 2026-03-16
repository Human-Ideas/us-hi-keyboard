#!/bin/bash
# US-hi v2.1 Installer by Mauricio Feijo
# https://github.com/mfeijo/us-hi-keyboard

if [[ $EUID -ne 0 ]]; then
   echo "Please run as root: sudo ./install.sh"
   exit 1
fi

if [[ ! -f "us_hi" ]]; then
    echo "Error: 'us_hi' symbol file not found in the current directory."
    echo "Make sure both 'us_hi' and 'install.sh' are in the same folder."
    exit 1
fi

echo "Installing US-hi v2.1 by Mauricio Feijo..."
echo

# 1. Copy the symbol definition
cp us_hi /usr/share/X11/xkb/symbols/us_hi
chmod 644 /usr/share/X11/xkb/symbols/us_hi
echo "✓ Symbol file installed and permissions set."
echo

# 2. Register in evdev.xml
EVDEV="/usr/share/X11/xkb/rules/evdev.xml"
if ! grep -q "us_hi" "$EVDEV"; then
    echo "Registering in evdev.xml..."
    python3 - "$EVDEV" <<'EOF'
import sys
path = sys.argv[1]
with open(path, 'r') as f:
    content = f.read()
new_layout = (
    "    <layout>\n"
    "      <configItem>\n"
    "        <n>us_hi</n>\n"
    "        <shortDescription>us-hi</shortDescription>\n"
    "        <description>English (US-hi)</description>\n"
    "        <languageList><iso639Id>eng</iso639Id></languageList>\n"
    "      </configItem>\n"
    "    </layout>\n"
)
content = content.replace('<layoutList>', '<layoutList>\n' + new_layout, 1)
with open(path, 'w') as f:
    f.write(content)
print("✓ Registered in evdev.xml.")
EOF
else
    echo "✓ Already in evdev.xml — skipping."
fi

# 3. Register in evdev.lst
EVDEV_LST="/usr/share/X11/xkb/rules/evdev.lst"
if ! grep -q "us_hi" "$EVDEV_LST"; then
    echo "Registering in evdev.lst..."
    sed -i '/^  us /a\  us_hi           English (US-hi)' "$EVDEV_LST"
    echo "✓ Registered in evdev.lst."
else
    echo "✓ Already in evdev.lst — skipping."
fi
echo

# 4. Clear XKB cache
rm -rf /var/lib/xkb/*
echo "✓ XKB cache cleared."
echo

# 5. Activate the layout for the current user
SUDO_USER_HOME=$(getent passwd "$SUDO_USER" | cut -d: -f6)
if [[ -n "$SUDO_USER" ]]; then
    sudo -u "$SUDO_USER" DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$(id -u $SUDO_USER)/bus" \
        gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us_hi')]"
    echo "✓ Layout activated for $SUDO_USER."
else
    gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us_hi')]"
    echo "✓ Layout activated."
fi
echo

echo "Installation complete! US-hi is now your active keyboard layout."
echo "No logout required."
echo
echo "To add it via Settings > Keyboard instead, log out and back in first."
