class Qshift < Formula
  desc "Check servers for weak and quantum-vulnerable cryptography"
  homepage "https://qshift.implemit.com"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Implemit/qshift/releases/download/v0.2.0/qshift-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "e550229e58124138ed290da9397b74b439f29f073b8df9d5201de1ca9bf56f04"
    end
    on_intel do
      url "https://github.com/Implemit/qshift/releases/download/v0.2.0/qshift-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "41815bf8fb2bd0ec1381996aed717f48778760aa950617d0e8db1c4370075a1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Implemit/qshift/releases/download/v0.2.0/qshift-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "25de6717fd63efad16a443b903b792da0531816338c55635154e26157369060b"
    end
    on_intel do
      url "https://github.com/Implemit/qshift/releases/download/v0.2.0/qshift-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e316bca630cd340c2771807d0b1b3a9b95b00f4314cbc45fd9049923491f7185"
    end
  end

  def install
    bin.install "qshift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qshift --version")
  end
end
