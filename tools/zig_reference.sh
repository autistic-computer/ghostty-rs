#!/usr/bin/env bash
# Build the Zig libghostty-vt as the reference for bench/ and test/differential/.
#
#   tools/zig_reference.sh GHOSTTY_CHECKOUT [PREFIX]
#
# GHOSTTY_CHECKOUT is a Ghostty source tree that carries the same C API
# additions as this crate. It is built with the Zig version it pins, at
# ReleaseFast and baseline CPU. PREFIX defaults to target/zig-reference.
set -euo pipefail
ghostty=${1:?usage: zig_reference.sh GHOSTTY_CHECKOUT [PREFIX]}
root=$(cd "$(dirname "$0")/.." && pwd)
prefix=$(mkdir -p "${2:-$root/target/zig-reference}" && cd "${2:-$root/target/zig-reference}" && pwd)
cd "$ghostty"
zig build -Demit-lib-vt=true -Doptimize=ReleaseFast -Dcpu=baseline --prefix "$prefix"
echo "$prefix"
