#!/bin/bash

echo "Compiling LÖVE game for the web..."

# Kill any existing server running on port 8000
fuser -k 8000/tcp 2>/dev/null

# Delete old files
echo "Deleting old files..."
rm -rf dist

# Compile ONLY the game folder instead of the whole workspace root
echo "Compiling game from the game folder..."
love.js game ./dist --title "Asteroid Shooter"

# Include browser-side error logging in the generated page.
cp browser-error-logger.js ./dist/
sed -i '/src="game.js"/i\    <script src="browser-error-logger.js"></script>' ./dist/index.html

# Start server
echo "Starting custom server on port 8000..."
python3 server.py