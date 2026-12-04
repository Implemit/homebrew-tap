#!/bin/sh
# Write Formula/qshift.rb for a release.
# Usage: render-formula.sh VERSION SHA256SUMS > Formula/qshift.rb
set -eu
v=$1
sums=$2
sha() {
  s=$(awk -v f="qshift-$v-$1.tar.gz" '$2 == f { print $1 }' "$sums")
  if ! printf '%s' "$s" | grep -Eq '^[0-9a-f]{64}$'; then
    echo "No checksum for qshift-$v-$1.tar.gz" >&2
    exit 1
  fi
  printf '%s' "$s"
}
mac_arm=$(sha aarch64-apple-darwin)
mac_x86=$(sha x86_64-apple-darwin)
linux_arm=$(sha aarch64-unknown-linux-musl)
linux_x86=$(sha x86_64-unknown-linux-musl)
base="https://github.com/Implemit/qshift/releases/download/v$v"
cat <<FORMULA
class Qshift < Formula
  desc "Check servers for weak and quantum-vulnerable cryptography"
  homepage "https://qshift.implemit.com"
  version "$v"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "$base/qshift-$v-aarch64-apple-darwin.tar.gz"
      sha256 "$mac_arm"
    end
    on_intel do
      url "$base/qshift-$v-x86_64-apple-darwin.tar.gz"
      sha256 "$mac_x86"
    end
  end

  on_linux do
    on_arm do
      url "$base/qshift-$v-aarch64-unknown-linux-musl.tar.gz"
      sha256 "$linux_arm"
    end
    on_intel do
      url "$base/qshift-$v-x86_64-unknown-linux-musl.tar.gz"
      sha256 "$linux_x86"
    end
  end

  def install
    bin.install "qshift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qshift --version")
  end
end
FORMULA
