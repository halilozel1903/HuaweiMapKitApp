#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"

# The emulator has no HMS Core, so the map stays empty. This checks that the app starts and its buttons work without it.
launch
shot start "TRAFFIC: OFF"
tap "FIT ROUTE"
tap "RESET CAMERA"
shot buttons "MAP: NORMAL"
