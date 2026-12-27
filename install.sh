#!/bin/sh
set -eu

repo_url="${PULSAR_REPO:-https://git.colony.technology/aquariuslab/pulsar.git}"
install_dir="${PULSAR_DIR:-$HOME/.local/share/pulsar}"
bin_dir="${PULSAR_BIN_DIR:-$HOME/.local/bin}"

# The earlier unqualified URL has a separate history. Preserve that checkout.
if [ -z "${PULSAR_REPO:-}" ] && [ -d "$install_dir/.git" ]; then
  previous=$(git -C "$install_dir" config --get remote.origin.url || true)
  host=https://git.colony.technology
  if [ "$previous" = "$host/pulsar.git" ]; then
    install_dir="$install_dir-aquariuslab"
  fi
fi
mkdir -p "$(dirname "$install_dir")" "$bin_dir"

if [ -d "$install_dir/.git" ]; then
  git -C "$install_dir" pull --ff-only origin main
else
  git clone --depth 1 "$repo_url" "$install_dir"
fi

if command -v cc >/dev/null 2>&1; then
  if command -v make >/dev/null 2>&1; then
    make -C "$install_dir" native
  else
    (cd "$install_dir" && cc -O3 -std=c11 -Wall -Wextra -Werror -ffp-contract=off \
      src/pbit_core.c src/highwayman_core.c src/qbit_core.c src/pulsar_core.c \
      src/pulsar_acoustic.c src/pulsar_qbit_zkqx.c src/pulsar_cli.c -o bin/pulsar)
  fi
  echo "[pulsar] compiled native iso c11 cli"
fi

chmod +x "$install_dir/bin/pulsar.mjs"
if [ -x "$install_dir/bin/pulsar" ] && ! command -v node >/dev/null 2>&1; then
  ln -sf "$install_dir/bin/pulsar" "$bin_dir/pulsar"
else
  ln -sf "$install_dir/bin/pulsar.mjs" "$bin_dir/pulsar"
fi

echo "[pulsar] installed -> $bin_dir/pulsar"
"$bin_dir/pulsar" verify --scale 100
