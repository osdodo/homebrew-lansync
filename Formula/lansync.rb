class Lansync < Formula
  desc "A local network text sharing tool built with Rust, supporting real-time sync between devices."
  homepage "https://github.com/osdodo/lansync"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/osdodo/lansync/releases/download/v0.1.0/lansync-v0.1.0-macos-aarch64.tar.gz"
      sha256 "459c942308d76314f86babd666f3ecf055f1ca996e017bb86a268be98323cdb6"
    else
      url "https://github.com/osdodo/lansync/releases/download/v0.1.0/lansync-v0.1.0-macos-x86_64.tar.gz"
      sha256 "87b31ae105692a75ec9c0f5dc37dea238a6a47316d7e64f8b1e0ed850e624476"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/osdodo/lansync/releases/download/v0.1.0/lansync-v0.1.0-linux-arm64.tar.gz"
      sha256 "ca52c41373390bea89364151f42c2c0b20013f712c2b90c3cd8318ddc911b1c7"
    else
      url "https://github.com/osdodo/lansync/releases/download/v0.1.0/lansync-v0.1.0-linux-x86_64.tar.gz"
      sha256 "b6e30d9c70fd2aa45ab4072394cd7b1121cf8af1d38d247c03379a5a5e4bd25d"
    end
  end

  def install
    bin.install "lansync"
  end

  test do
    assert_match "lansync", shell_output("#{bin}/lansync --version")
  end
end
