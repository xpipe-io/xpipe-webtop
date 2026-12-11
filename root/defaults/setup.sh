#!/usr/bin/env bash

ulimit -c 0

# Power related
setterm blank 0
setterm powerdown 0

STATE_FILE="/defaults/setup"
if [ -f $STATE_FILE ]; then
  return
fi

# Generate remmina secret for pw encryption
remmina --help &>/dev/null

# Disable compositing and screen locking
if [ ! -f $HOME/.config/kwinrc ]; then
  kwriteconfig6 --file $HOME/.config/kwinrc --group Compositing --key Enabled false
fi
if [ ! -f $HOME/.config/kscreenlockerrc ]; then
  kwriteconfig6 --file $HOME/.config/kscreenlockerrc --group Daemon --key Autolock false
fi
if [ ! -f $HOME/.config/kdeglobals ]; then
  # XPipe reads the display scale from Xft.dpi, which KDE only sets if X11 clients scale themselves
  kwriteconfig6 --file $HOME/.config/kdeglobals --group KScreen --key XwaylandClientsScale true
fi

if [ ! -f "$HOME/.config/konsolerc" ]; then
  kwriteconfig6 --file $HOME/.config/konsolerc --group General --key ConfigVersion 1
  kwriteconfig6 --file $HOME/.config/konsolerc --group KonsoleWindow --key UseSingleInstance true
  kwriteconfig6 --file $HOME/.config/konsolerc --group "Notification Messages" --key CloseAllTabs true
  kwriteconfig6 --file $HOME/.config/konsolerc --group "Notification Messages" --key CloseSingleTab true
fi

# Show hidden files in dolphin, a lot of relevant files like ~/.ssh or ~/.kube are hidden.
# Once the user changes the view settings, dolphin moves them from the file into an extended attribute of the
# directory if the file system supports that. So both have to be missing to not override a choice of the user
DOLPHIN_VIEW_DIR="$HOME/.local/share/dolphin/view_properties/global"
DOLPHIN_VIEW_ATTRIBUTE="user.kde.fm.viewproperties#1"
if [ ! -f "$DOLPHIN_VIEW_DIR/.directory" ] && ! getfattr -n "$DOLPHIN_VIEW_ATTRIBUTE" "$DOLPHIN_VIEW_DIR" &> /dev/null; then
  mkdir -p "$DOLPHIN_VIEW_DIR"
  # Dolphin discards the file if it does not contain the version
  kwriteconfig6 --file "$DOLPHIN_VIEW_DIR/.directory" --group Dolphin --key Version 4
  kwriteconfig6 --file "$DOLPHIN_VIEW_DIR/.directory" --group Dolphin --key Timestamp "$(date +'%Y,%-m,%-d,%-H,%-M,%-S.%3N')"
  kwriteconfig6 --file "$DOLPHIN_VIEW_DIR/.directory" --group Settings --key HiddenFilesShown true
fi

if [ ! -f "$HOME/.config/kwalletrc" ]; then
  kwriteconfig6 --file $HOME/.config/kwalletrc --group Wallet --key Enabled false
fi

# Power related
setterm blank 0
setterm powerdown 0

# Setup permissive clipboard rules
KWIN_RULES_FILE="$HOME/.config/kwinrulesrc"
RULE_DESC="wl-clipboard support"
if ! grep -q "$RULE_DESC" "$KWIN_RULES_FILE" 2>/dev/null; then
  echo "Applying KWin clipboard rule..."
  if command -v uuidgen &> /dev/null; then
    RULE_ID=$(uuidgen)
  else
    RULE_ID=$(cat /proc/sys/kernel/random/uuid)
  fi
  count=$(kreadconfig6 --file "$KWIN_RULES_FILE" --group General --key count --default 0)
  new_count=$((count + 1))
  kwriteconfig6 --file "$KWIN_RULES_FILE" --group General --key count "$new_count"
  existing_rules=$(kreadconfig6 --file "$KWIN_RULES_FILE" --group General --key rules)
  if [ -z "$existing_rules" ]; then
    kwriteconfig6 --file "$KWIN_RULES_FILE" --group General --key rules "$RULE_ID"
  else
    kwriteconfig6 --file "$KWIN_RULES_FILE" --group General --key rules "$existing_rules,$RULE_ID"
  fi
  kwriteconfig6 --file "$KWIN_RULES_FILE" --group "$RULE_ID" --key Description "$RULE_DESC"
  kwriteconfig6 --file "$KWIN_RULES_FILE" --group "$RULE_ID" --key wmclass "wl-(copy|paste)"
  kwriteconfig6 --file "$KWIN_RULES_FILE" --group "$RULE_ID" --key wmclassmatch 3
  kwriteconfig6 --file "$KWIN_RULES_FILE" --group "$RULE_ID" --key skiptaskbar --type bool "true"
  kwriteconfig6 --file "$KWIN_RULES_FILE" --group "$RULE_ID" --key skiptaskbarrule 2
  kwriteconfig6 --file "$KWIN_RULES_FILE" --group "$RULE_ID" --key skipswitcher --type bool "true"
  kwriteconfig6 --file "$KWIN_RULES_FILE" --group "$RULE_ID" --key skipswitcherrule 2
  kwriteconfig6 --file "$KWIN_RULES_FILE" --group "$RULE_ID" --key fsplevel 3
  kwriteconfig6 --file "$KWIN_RULES_FILE" --group "$RULE_ID" --key fsplevelrule 2
  kwriteconfig6 --file "$KWIN_RULES_FILE" --group "$RULE_ID" --key noborder --type bool "true"
  kwriteconfig6 --file "$KWIN_RULES_FILE" --group "$RULE_ID" --key noborderrule 2
fi

# Directories
sudo rm -f /usr/share/dbus-1/system-services/org.freedesktop.UDisks2.service
mkdir -p "${HOME}/.config/autostart" "${HOME}/.XDG" "${HOME}/.local/share/"
chmod 700 "${HOME}/.XDG"
touch "${HOME}/.local/share/user-places.xbel"

# Setup application DB
if [ ! -f "/etc/xdg/menus/applications.menu" ]; then
  sudo mv \
    /etc/xdg/menus/plasma-applications.menu \
    /etc/xdg/menus/applications.menu
fi
kbuildsycoca6

sudo touch "$STATE_FILE"
