#!/bin/bash
# US-hi v2.1 Uninstaller by Mauricio Feijo
# https://github.com/mfeijo/us-hi-keyboard

if [[ $EUID -ne 0 ]]; then
   echo "Please run as root: sudo ./uninstall.sh"
   exit 1
fi

echo "Uninstalling US-hi v2.1..."
echo

# 1. Remove symbol file
if [[ -f "/usr/share/X11/xkb/symbols/us_hi" ]]; then
    rm /usr/share/X11/xkb/symbols/us_hi
    echo "✓ Symbol file removed."
else
    echo "✓ Symbol file not found — already removed."
fi

# 2. Remove from evdev.xml
EVDEV="/usr/share/X11/xkb/rules/evdev.xml"
if grep -q "us_hi" "$EVDEV"; then
    python3 - "$EVDEV" <<'EOF'
import sys, re
path = sys.argv[1]
with open(path, 'r') as f:
    content = f.read()
pattern = r'\s*<layout>\s*<configItem>\s*<n>us_hi</n>.*?</configItem>\s*</layout>'
content = re.sub(pattern, '', content, flags=re.DOTALL)
with open(path, 'w') as f:
    f.write(content)
print("✓ Removed from evdev.xml.")
EOF
else
    echo "✓ Not in evdev.xml — skipping."
fi

# 3. Remove from evdev.lst
EVDEV_LST="/usr/share/X11/xkb/rules/evdev.lst"
if grep -q "us_hi" "$EVDEV_LST"; then
    sed -i '/us_hi/d' "$EVDEV_LST"
    echo "✓ Removed from evdev.lst."
else
    echo "✓ Not in evdev.lst — skipping."
fi
echo

# 4. Clear XKB cache
rm -rf /var/lib/xkb/*
echo "✓ XKB cache cleared."
echo

# 5. Restore default US layout
if [[ -n "$SUDO_USER" ]]; then
    sudo -u "$SUDO_USER" DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$(id -u $SUDO_USER)/bus" \
        gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us')]"
    echo "✓ Restored default US layout for $SUDO_USER."
else
    gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us')]"
    echo "✓ Restored default US layout."
fi
echo

echo "Uninstallation complete!"
