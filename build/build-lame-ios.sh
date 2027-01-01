#!/usr/bin/env bash
set -euo pipefail

# Builds static arm64 libmp3lame.a for iOS so Filee.iOS encodes Video/Audio -> MP3 100% offline.
LAME_VERSION="3.100"
WORK_DIR="${PWD}/.lame-ios-build"
OUT_DIR="${PWD}/src/Filee.Engines.iOS/Native"

mkdir -p "$WORK_DIR" "$OUT_DIR"
cd "$WORK_DIR"

if [ ! -f "lame-${LAME_VERSION}.tar.gz" ]; then
  curl -fsSL "https://sourceforge.net/projects/lame/files/lame/${LAME_VERSION}/lame-${LAME_VERSION}.tar.gz/download" -o "lame-${LAME_VERSION}.tar.gz"
fi

rm -rf "lame-${LAME_VERSION}"
tar -xzf "lame-${LAME_VERSION}.tar.gz"
cd "lame-${LAME_VERSION}"

SDK_PATH="$(xcrun --sdk iphoneos --show-sdk-path)"
CC="$(xcrun --sdk iphoneos -f clang)"
CFLAGS="-arch arm64 -isysroot ${SDK_PATH} -miphoneos-version-min=16.0 -O2 -fembed-bitcode-marker"

./configure   --host=aarch64-apple-darwin   --enable-static   --disable-shared   --disable-frontend   --disable-decoder   CC="$CC"   CFLAGS="$CFLAGS"   LDFLAGS="$CFLAGS"

make -j"$(sysctl -n hw.ncpu)"
cp libmp3lame/.libs/libmp3lame.a "${OUT_DIR}/libmp3lame.a"
ls -lh "${OUT_DIR}/libmp3lame.a"
echo "Built static arm64 libmp3lame.a successfully!"
