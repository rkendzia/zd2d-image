#!/bin/bash

set -e

echo "Starting 7 Days to Die Server setup..."

# Define variables
STEAMCMD_DIR="/home/steam/steamcmd"
SERVER_DIR="/home/steam/7d2d-server"
APP_ID="294420"

# Update/Install 7 Days to Die Dedicated Server
echo "Installing/Updating 7 Days to Die Dedicated Server..."
${STEAMCMD_DIR}/steamcmd.sh \
    +force_install_dir ${SERVER_DIR} \
    +login anonymous \
    +app_update ${APP_ID} validate \
    +quit

echo "7 Days to Die Server installation complete!"

# Start the server if no arguments provided, otherwise execute the command
if [ $# -eq 0 ]; then
    echo "Starting 7 Days to Die Server..."
    cd ${SERVER_DIR}
    exec ./7DaysToDieServer.x86_64 -configfile=serverconfig.xml
else
    exec "$@"
fi
