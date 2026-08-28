#!/usr/bin/env bash

set -euo pipefail

if [[ "$(uname -s)" != "Linux" ]]; then
  echo "error: install_linux.sh only supports Linux" >&2
  exit 1
fi

if (( $# != 0 )); then
  echo "usage: ./install_linux.sh" >&2
  echo "       this installer always builds and installs the release bundle" >&2
  exit 2
fi

project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
release_bundle="$project_root/build/linux/x64/release/bundle"
release_binary="$release_bundle/cyclocks"
install_dir="/opt/cyclocks"
binary_link="/usr/bin/cyclocks"

cd -- "$project_root"
flutter build linux --release

if [[ ! -x "$release_binary" ]]; then
  echo "error: release binary was not created at $release_binary" >&2
  exit 1
fi

echo "Installing the release bundle in $install_dir..."
sudo rm -rf -- "$install_dir"
sudo mv -- "$release_bundle" "$install_dir"

echo "Resetting $binary_link..."
sudo rm -f -- "$binary_link"
sudo ln -s -- "$install_dir/cyclocks" "$binary_link"

echo "Cyclocks installed. Run it with: cyclocks"
