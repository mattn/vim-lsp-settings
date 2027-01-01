#!/bin/sh

set -e

version="v0.0-4053-g89d4d98a"
os=$(uname -s | tr "[:upper:]" "[:lower:]")
arch=$(uname -m)

case $arch in
aarch64)
  arch=arm64
  ;;
esac

case $os in
linux)
  platform="linux-static-$arch"
  dir="verible-$version"
  ;;
darwin)
  platform="macOS"
  dir="verible-$version-macOS"
  ;;
*)
  printf "Operating system '%s' not supported by bash installer" "$os"
  exit 1
  ;;
esac

url="https://github.com/chipsalliance/verible/releases/download/$version/verible-$version-$platform.tar.gz"
archive=$(basename "$url")
path_to_binary="$dir/bin/verible-verilog-ls"

curl -L -o "$archive" "$url"
tar -xzvf "$archive" "$path_to_binary"
mv "$path_to_binary" .
rm -r "$archive" "$dir"
