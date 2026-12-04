class Qshift < Formula
  desc "Check servers for weak and quantum-vulnerable cryptography"
  homepage "https://qshift.implemit.com"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Implemit/qshift/releases/download/v0.1.0/qshift-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "917fc01b76f7f8dc3e327a40b4ed4568c903706335914137948899b86fcb9d08"
    end
    on_intel do
      url "https://github.com/Implemit/qshift/releases/download/v0.1.0/qshift-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "132187efea70dc84b310fe63b5b0507d56fed44ea0164525fcc3a10c28a9fc4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Implemit/qshift/releases/download/v0.1.0/qshift-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "49fe589c825873ee6853883afaaac39380f50107799d60ef59f82ce1e002c0d0"
    end
    on_intel do
      url "https://github.com/Implemit/qshift/releases/download/v0.1.0/qshift-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1e29ba952c50084b8d5df077214d0aa2aef91a80d955de7bff37116e0bd84c6a"
    end
  end

  def install
    bin.install "qshift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qshift --version")
  end
end
