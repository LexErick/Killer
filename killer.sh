#!/bin/bash

TARGET_DIR="$PWD"

echo -e "\n[--- Script to Remove C Files ---]\n"

# Remove intermediate C files...
rm -rf "$TARGET_DIR"/*.i
rm -rf "$TARGET_DIR"/*.s
rm -rf "$TARGET_DIR"/*.o

# Remove executable without extension (but keep *.c)...
find "$TARGET_DIR" -maxdepth 1 -type f -executable ! -name "*.c" ! -name "*.*" -delete
