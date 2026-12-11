#!/bin/bash

export QT_QPA_PLATFORM=wayland
# The base image sets this to gtk3, which makes Qt apps use the GTK settings (Adwaita icons, GTK dialogs) instead of the KDE ones
export QT_QPA_PLATFORMTHEME=kde
export XDG_CURRENT_DESKTOP=KDE
export XDG_SESSION_TYPE=wayland
export KDE_SESSION_VERSION=6
export DISPLAY=:1
export ZED_ALLOW_EMULATED_GPU=1
export ELECTRON_OZONE_PLATFORM_HINT=auto
export DEBIAN_FRONTEND=noninteractive
export MOZ_ENABLE_WAYLAND=0
# Use the regular system bus of the dbusd service instead of the private one of the selkies session
export DBUS_SYSTEM_BUS_ADDRESS=unix:path=/run/dbus/system_bus_socket
