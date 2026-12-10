#!/bin/bash
set -e

GODOT_VERSION=$1  # e.g., "4.5-stable"
GODOT_CPP_PATH=$2
BASE_URL="https://github.com/NodotProject/godot-cpp-builds/releases/download"

# Convert Windows path to Unix path if on Windows
if [[ -n "$RUNNER_OS" && "$RUNNER_OS" == "Windows" ]]; then
  GODOT_CPP_PATH=$(cygpath -u "$GODOT_CPP_PATH")
fi

echo "Setting up godot-cpp with prebuilt binaries for version: $GODOT_VERSION"

# Download prebuilt package (contains both source and binaries)
PREBUILT_ZIP="godot-cpp-prebuilt-godot-$GODOT_VERSION.zip"
RELEASE_URL="${BASE_URL}/godot-${GODOT_VERSION}/${PREBUILT_ZIP}"

echo "Downloading godot-cpp package from: $RELEASE_URL"
if ! curl -fsSL --retry 3 --retry-delay 2 "$RELEASE_URL" -o "/tmp/${PREBUILT_ZIP}"; then
  echo "Error: Prebuilt package not found for version $GODOT_VERSION"
  echo "Please check that this version exists at:"
  echo "https://github.com/NodotProject/godot-cpp-builds/releases"
  exit 1
fi

# Extract everything to a temp directory
echo "Extracting godot-cpp package..."
rm -rf "/tmp/godot-cpp-prebuilt-extract"
mkdir -p "/tmp/godot-cpp-prebuilt-extract"
unzip -oq "/tmp/${PREBUILT_ZIP}" -d "/tmp/godot-cpp-prebuilt-extract"

# Create the target directory if it doesn't exist
mkdir -p "$GODOT_CPP_PATH"

# Move all contents (source + binaries) to the target path
echo "Installing godot-cpp to $GODOT_CPP_PATH..."
if [ -d "/tmp/godot-cpp-prebuilt-extract/godot-cpp-prebuilt" ]; then
  # Copy all contents from the extracted directory
  cp -r /tmp/godot-cpp-prebuilt-extract/godot-cpp-prebuilt/* "$GODOT_CPP_PATH/" 2>&1 || {
    echo "Error: Failed to copy godot-cpp files"
    echo "Contents of /tmp/godot-cpp-prebuilt-extract:"
    ls -la /tmp/godot-cpp-prebuilt-extract/
    exit 1
  }
else
  echo "Error: Unexpected archive structure"
  echo "Contents of /tmp/godot-cpp-prebuilt-extract:"
  ls -la /tmp/godot-cpp-prebuilt-extract/
  exit 1
fi

# Verify binaries were copied
if [ ! -d "$GODOT_CPP_PATH/bin" ] || ( ! compgen -G "$GODOT_CPP_PATH/bin/*.a" > /dev/null && ! compgen -G "$GODOT_CPP_PATH/bin/*.lib" > /dev/null ); then
  echo "Error: No binaries found in $GODOT_CPP_PATH/bin/ after extraction"
  echo "Contents of godot-cpp directory:"
  ls -la "$GODOT_CPP_PATH/"
  exit 1
fi

# Verify source files were copied
if [ ! -f "$GODOT_CPP_PATH/SConstruct" ]; then
  echo "Warning: SConstruct not found - source files may be missing"
fi

# Clean up
rm -rf "/tmp/${PREBUILT_ZIP}" "/tmp/godot-cpp-prebuilt-extract"

echo "Setup complete! godot-cpp installed to $GODOT_CPP_PATH"
echo "Installed binaries:"
ls -lh "$GODOT_CPP_PATH/bin/" | head -10
echo "Source files present: $([ -f "$GODOT_CPP_PATH/SConstruct" ] && echo "Yes" || echo "No")"
echo "godot-cpp-path=$GODOT_CPP_PATH" >> $GITHUB_OUTPUT
