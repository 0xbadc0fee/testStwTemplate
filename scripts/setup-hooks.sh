#!/bin/bash

echo "Installing Git Hooks"
HOOK_SRC_DIR="scripts/hooks"
HOOK_DEST_DIR=".git/hooks"

for hook in "$HOOK_SRC_DIR"/*; do
	hookname=$(basename "$hook")
	cp "$hook" "$HOOK_DEST_DIR/$hookname"
	chmod +x "$HOOK_DEST_DIR/$hookname"
done

echo "Git hooks installed"