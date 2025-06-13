#!/bin/bash

# Exit immediately if any command fails
set -e

# Save the current path (assumes we're in lbr-stack/docker)
CURRENT_DIR=$(pwd)
LBR_STACK_DIR=$(dirname "$CURRENT_DIR")  # this is lbr-stack
WORKSPACE_DIR=$(realpath "$LBR_STACK_DIR/../lbr_docker_ws")

# Create workspace and src directories
mkdir -p "$WORKSPACE_DIR/src"

# Move the entire lbr-stack repo into src/
mv "$LBR_STACK_DIR" "$WORKSPACE_DIR/src/"

# Move the docker folder out of lbr-stack and into lbr_ws/
mv "$WORKSPACE_DIR/src/lbr-stack/docker" "$WORKSPACE_DIR/docker"

echo "Workspace successfully created at: $WORKSPACE_DIR"

