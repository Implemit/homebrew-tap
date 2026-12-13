class Clarypt < Formula
  desc "Check servers for weak and quantum-vulnerable cryptography"
  homepage "https://clarypt.com"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Implemit/clarypt/releases/download/v0.2.1/clarypt-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "601d8c0c73d759f905639a128f7fb9c4fafb877a0c46197a5417108e79d37fc0"
    end
    on_intel do
      url "https://github.com/Implemit/clarypt/releases/download/v0.2.1/clarypt-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "f2ad4ccf1e7b7aa372b3814f5b582c107102191926de2f68a01618f2d83df119"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Implemit/clarypt/releases/download/v0.2.1/clarypt-0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a82b55288b607570aba79a7f1fec2e7e2b1e8a4c115ba5ead261ba5263792429"
    end
    on_intel do
      url "https://github.com/Implemit/clarypt/releases/download/v0.2.1/clarypt-0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a026255cdf29f6235c92aa80d7294aef5f259a45bd294540c9676591b0e43d1b"
    end
  end

  def install
    bin.install "clarypt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clarypt --version")
  end
end
