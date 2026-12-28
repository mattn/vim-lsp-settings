#!/bin/sh

set -e

"$(dirname "$0")/go_install.sh" github.com/nametake/golangci-lint-langserver@latest
"$(dirname "$0")/go_install.sh" github.com/golangci/golangci-lint/v2/cmd/golangci-lint@latest
