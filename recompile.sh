#!/bin/bash

# Quick recompile script for fast iteration
echo "Clearing old build..."
rm -rf dist

echo "Compiling fresh game and index.html..."
love.js game ./dist --title "Asteroid Shooter"

echo "Rebuild complete!"