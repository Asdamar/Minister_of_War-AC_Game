#!/usr/bin/env bash
set -euo pipefail

export ANDROID_HOME="/opt/android-sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"

sudo mkdir -p "$ANDROID_HOME/cmdline-tools"
sudo chown -R "$(whoami)" "$ANDROID_HOME"

if [ ! -d "$ANDROID_HOME/cmdline-tools/latest" ]; then
  echo "==> Downloading Android SDK Command-Line Tools..."
  curl -fsSL "https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip" -o /tmp/cmdline-tools.zip
  unzip -q /tmp/cmdline-tools.zip -d /tmp/cmdline-extract
  mv /tmp/cmdline-extract/cmdline-tools "$ANDROID_HOME/cmdline-tools/latest"
  rm -rf /tmp/cmdline-tools.zip /tmp/cmdline-extract
fi

export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH"

yes | sdkmanager --licenses >/dev/null 2>&1 || true
sdkmanager \
  "platform-tools" \
  "platforms;android-35" \
  "build-tools;35.0.0" \
  "ndk;27.2.12479018" \
  "cmake;3.22.1"

if ! grep -q "ANDROID_HOME" "$HOME/.bashrc"; then
  echo 'export ANDROID_HOME=/opt/android-sdk' >> "$HOME/.bashrc"
  echo 'export ANDROID_SDK_ROOT=/opt/android-sdk' >> "$HOME/.bashrc"
  echo 'export PATH=$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH' >> "$HOME/.bashrc"
fi

echo "==> Android SDK 35, NDK 27.2.12479018, CMake 3.22.1, and Gradle are ready!"
