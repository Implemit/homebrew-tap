class Qshift < Formula
  desc "Check servers for weak and quantum-vulnerable cryptography"
  homepage "https://qshift.implemit.com"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Implemit/qshift/releases/download/v0.1.1/qshift-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "9c9793f2bad89dcaa2d8b9c7945bea3ff12160fcde5315f453a42cffa60ba061"
    end
    on_intel do
      url "https://github.com/Implemit/qshift/releases/download/v0.1.1/qshift-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "afac0d536378fcc446c01bb6f70d39541c304980abe3395a72474d83d447c0f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Implemit/qshift/releases/download/v0.1.1/qshift-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "de6bc24177c15f7b051f1ba393965b9835a18305d8d7f8c2f4961a5a2d49ca1b"
    end
    on_intel do
      url "https://github.com/Implemit/qshift/releases/download/v0.1.1/qshift-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a5bcc73b5b4e25c4c67e030c9705024d2867d433f95ff3f8608ebfef3dcdbc5"
    end
  end

  def install
    bin.install "qshift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qshift --version")
  end
end
