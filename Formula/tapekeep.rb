class Tapekeep < Formula
  desc "Records your AI coding sessions into an archive you host"
  homepage "https://tapekeep.dev"
  version "1.0.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://get.tapekeep.dev/v1.0.2/tapekeep-aarch64-apple-darwin.tar.gz"
      sha256 "7012446fcc97dea1374d4fd62436a186e1b98e1857c2e54db33dcf53d798b96a"
    end
    on_intel do
      url "https://get.tapekeep.dev/v1.0.2/tapekeep-x86_64-apple-darwin.tar.gz"
      sha256 "ff2a2c45f67ebcd2384f399e7c083e06896154d075210198e4b28e36ca098896"
    end
  end

  on_linux do
    on_arm do
      url "https://get.tapekeep.dev/v1.0.2/tapekeep-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "182296daf05c33e5d7f150da99175169cb30ab54b33c13afae430e64bfe18067"
    end
    on_intel do
      url "https://get.tapekeep.dev/v1.0.2/tapekeep-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9ca85f5909be67efaca0782604b61f5c78f2cdd56a895193a86d188c28306aa"
    end
  end

  def install
    bin.install "tapekeep" if File.exist?("tapekeep")
    bin.install "tapekeepd" if File.exist?("tapekeepd")
  end

  test do
    assert_match "1.0.2", shell_output("#{bin}/tapekeep --version")
  end
end
