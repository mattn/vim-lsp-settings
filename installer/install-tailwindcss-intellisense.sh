#!/bin/sh

set -e

"$(dirname "$0")/npm_install.sh" tailwindcss-language-server @tailwindcss/language-server
mv tailwindcss-language-server tailwindcss-intellisense
