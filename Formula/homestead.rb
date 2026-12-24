class Homestead < Formula
  desc "Single-binary SQLite Backend-as-a-Service built for apps and AI agents"
  homepage "https://myhomestead.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/myhomestead/homestead/releases/download/v0.1.0/homestead-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "8b7bbe4d11ebca32385a7c951eb2d8e674dffe81f2c46fe3ce50adabc33fb23a"
    else
      url "https://github.com/myhomestead/homestead/releases/download/v0.1.0/homestead-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "ea19d49415dd076aa850242fe4e2f6f7d4bc5a24d85df56e63eea9a2639cc02f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/myhomestead/homestead/releases/download/v0.1.0/homestead-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ede96bdab25072d1815d84c7bdadca35bf7540cf6b40d7f57683f3feae5ad06"
    else
      url "https://github.com/myhomestead/homestead/releases/download/v0.1.0/homestead-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43e4d65c8038986288a826ebe3f1dc955d75aa685798ceba0d220dc9245bc5c7"
    end
  end

  def install
    bin.install "homestead"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/homestead --version")
  end
end
