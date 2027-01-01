#!/bin/sh

set -e

os="$(uname -s | tr "[:upper:]" "[:lower:]")"
arch="$(uname -m)"

case $os in
darwin)
  # a zip file in spite of its name
  ext=sit
  ;;
linux)
  ext=tar.gz
  ;;
*)
  echo "$os is not supported"
  exit 1
  ;;
esac

case $arch in
aarch64 | arm64)
  suffix=-aarch64
  ;;
x86_64)
  suffix=
  ;;
*)
  echo "$arch is not supported"
  exit 1
  ;;
esac

version=271.6135.0
archive="kotlin-server-${version}${suffix}.${ext}"

curl -L -o "$archive" "https://download.jetbrains.com/language-server/kotlin-server/${version}/${archive}"
case $ext in
sit) unzip "$archive" ;;
*) tar -xzf "$archive" ;;
esac
rm "$archive"
ln -s "kotlin-server-${version}/kotlin-lsp.sh" kotlin-lsp
