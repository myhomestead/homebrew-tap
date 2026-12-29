class Homestead < Formula
  desc "Single-binary SQLite Backend-as-a-Service built for apps and AI agents"
  homepage "https://myhomestead.dev"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/myhomestead/homestead/releases/download/v0.3.0/homestead-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "2ecf45f0522be7373151393b9b00c66826f5c41846dd76e6301c80f339feba8d"
    else
      url "https://github.com/myhomestead/homestead/releases/download/v0.3.0/homestead-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "9d0eb3a777f0facd3244aa4e8a3142ea2ef728c8679636644fb76c040a8d2f24"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/myhomestead/homestead/releases/download/v0.3.0/homestead-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b7e15168b0387ff1222702154a572358c272f1d8c20580e60fbb506147f8c51"
    else
      url "https://github.com/myhomestead/homestead/releases/download/v0.3.0/homestead-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "41ee5f461603783eea9bbbb418466d15fd1595abf0a4add226a37acd00cd546f"
    end
  end

  def install
    bin.install "homestead"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/homestead --version")
  end
end
