class Homestead < Formula
  desc "Single-binary SQLite Backend-as-a-Service built for apps and AI agents"
  homepage "https://myhomestead.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/myhomestead/homestead/releases/download/v0.2.0/homestead-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "d2a725eb987f0700e2f24f894ed10891575b7b16e315dd37c81a847176d388bb"
    else
      url "https://github.com/myhomestead/homestead/releases/download/v0.2.0/homestead-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "38da30ceb4561fab2a6876b8179614e8aed33386e091bad0bb4b990ff47e7c9f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/myhomestead/homestead/releases/download/v0.2.0/homestead-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4f642488b4d004dd37d5e6c9718bb2cd3a06e5a053de94ea2eb3f96d4e941a4"
    else
      url "https://github.com/myhomestead/homestead/releases/download/v0.2.0/homestead-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2263b0adc4bfd924b6d43c6021b754862c0bee72d8c0aef886cb822e7351cc6"
    end
  end

  def install
    bin.install "homestead"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/homestead --version")
  end
end
