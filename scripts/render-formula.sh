#!/bin/sh
# Write Formula/clarypt.rb for a release.
# Usage: render-formula.sh VERSION SHA256SUMS > Formula/clarypt.rb
set -eu
v=$1
sums=$2
sha() {
  s=$(awk -v f="clarypt-$v-$1.tar.gz" '$2 == f { print $1 }' "$sums")
  if ! printf '%s' "$s" | grep -Eq '^[0-9a-f]{64}$'; then
    echo "No checksum for clarypt-$v-$1.tar.gz" >&2
    exit 1
  fi
  printf '%s' "$s"
}
mac_arm=$(sha aarch64-apple-darwin)
mac_x86=$(sha x86_64-apple-darwin)
linux_arm=$(sha aarch64-unknown-linux-musl)
linux_x86=$(sha x86_64-unknown-linux-musl)
base="https://github.com/Implemit/clarypt/releases/download/v$v"
cat <<FORMULA
class Clarypt < Formula
  desc "Check servers for weak and quantum-vulnerable cryptography"
  homepage "https://clarypt.com"
  version "$v"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "$base/clarypt-$v-aarch64-apple-darwin.tar.gz"
      sha256 "$mac_arm"
    end
    on_intel do
      url "$base/clarypt-$v-x86_64-apple-darwin.tar.gz"
      sha256 "$mac_x86"
    end
  end

  on_linux do
    on_arm do
      url "$base/clarypt-$v-aarch64-unknown-linux-musl.tar.gz"
      sha256 "$linux_arm"
    end
    on_intel do
      url "$base/clarypt-$v-x86_64-unknown-linux-musl.tar.gz"
      sha256 "$linux_x86"
    end
  end

  def install
    bin.install "clarypt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clarypt --version")
  end
end
FORMULA
