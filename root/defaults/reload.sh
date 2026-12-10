#!/usr/bin/env bash

$XPIPE_PACKAGE daemon stop --wait
qdbus6 org.kde.Shutdown /Shutdown org.kde.Shutdown.logout
exit 0
