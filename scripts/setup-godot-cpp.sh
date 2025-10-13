#!/bin/bash
set -e

GODOT_VERSION=$1  # e.g., "4.5-stable"
GODOT_CPP_PATH=$2
BASE_URL="https://github.com/NodotProject/godot-cpp-builds/releases/download"

# Convert Windows path to Unix path if on Windows
if [[ -n "$RUNNER_OS" && "$RUNNER_OS" == "Windows" ]]; then
  GODOT_CPP_PATH=$(cygpath -u "$GODOT_CPP_PATH")
fi

echo "Setting up prebuilt godot-cpp binaries for version: $GODOT_VERSION"

# Verify godot-cpp directory exists (user's submodule)
if [ ! -d "$GODOT_CPP_PATH" ]; then
  echo "Error: godot-cpp directory not found at $GODOT_CPP_PATH"
  echo "Make sure godot-cpp is checked out as a submodule"
  exit 1
fi

# Download prebuilt binaries
PREBUILT_ZIP="godot-cpp-prebuilt-godot-$GODOT_VERSION.zip"
RELEASE_URL="${BASE_URL}/godot-${GODOT_VERSION}/${PREBUILT_ZIP}"

echo "Downloading prebuilt binaries from: $RELEASE_URL"
if ! curl -f -L "$RELEASE_URL" -o "/tmp/${PREBUILT_ZIP}"; then
  echo "Error: Prebuilt binaries not found for version $GODOT_VERSION"
  echo "Please check that this version exists at:"
  echo "https://github.com/NodotProject/godot-cpp-builds/releases"
  exit 1
fi

# Extract prebuilt binaries to bin/ directory
echo "Extracting prebuilt binaries to $GODOT_CPP_PATH/bin/..."
mkdir -p "$GODOT_CPP_PATH/bin"
unzip -q "/tmp/${PREBUILT_ZIP}" -d "/tmp/godot-cpp-prebuilt-extract"

# Move all library files to the bin directory
mv /tmp/godot-cpp-prebuilt-extract/godot-cpp-prebuilt/* "$GODOT_CPP_PATH/bin/"

# Clean up
rm -rf "/tmp/${PREBUILT_ZIP}" "/tmp/godot-cpp-prebuilt-extract"

echo "Setup complete! Prebuilt binaries installed to $GODOT_CPP_PATH/bin/"
echo "godot-cpp-path=$GODOT_CPP_PATH" >> $GITHUB_OUTPUT
