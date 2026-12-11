#!/bin/bash

. /defaults/setup.sh

# Export variables globally so all children inherit them
. /defaults/environment.sh

sudo mkdir -p /tmp/.X11-unix
sudo chmod 1777 /tmp/.X11-unix

dbus-run-session bash -l -c '
    WAYLAND_DISPLAY=wayland-1 python3 /kwin-xwayland.py &
    KWIN_PID=$!
    sleep 2

    # Everything else has to connect to the nested compositor of kwin.
    # Otherwise the windows show up fullscreen in the outer selkies compositor on top of the desktop
    export WAYLAND_DISPLAY=wayland-0

    /usr/lib/$(uname -m)-linux-gnu/libexec/polkit-kde-authentication-agent-1 &

    # The autostart scripts are not run by KDE, so we have to do it manually
    nohup bash /defaults/autostart.sh &> $HOME/webtop-autostart.log & disown

    plasmashell
    kill $KWIN_PID
' > "$HOME/webtop-session.log" 2>&1

sleep 5
