class Tapekeep < Formula
  desc "Records your AI coding sessions into an archive you host"
  homepage "https://tapekeep.dev"
  version "1.0.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.tapekeep.dev/v1.0.3/tapekeep-aarch64-apple-darwin.tar.gz"
      sha256 "238b3ea9eec1a014c0bf36e532b8043a90657f37cc29661d06f9c5e25408b8d2"
    end
    on_intel do
      url "https://get.tapekeep.dev/v1.0.3/tapekeep-x86_64-apple-darwin.tar.gz"
      sha256 "e9d21f0c550e5b72573f26f703579b4e950fa5d7d68e88044c7434337f989094"
    end
  end

  on_linux do
    on_arm do
      url "https://get.tapekeep.dev/v1.0.3/tapekeep-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "66000dc107427ccafad40b737103671429df853c4806900b483d6f89085277f5"
    end
    on_intel do
      url "https://get.tapekeep.dev/v1.0.3/tapekeep-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "765bd595a65e488cddc025c73156bc0e6040adc90d110b39e9e4d9b52dde2883"
    end
  end

  def install
    bin.install "tapekeep" if File.exist?("tapekeep")
    bin.install "tapekeepd" if File.exist?("tapekeepd")
  end

  test do
    assert_match "1.0.3", shell_output("#{bin}/tapekeep --version")
  end
end
