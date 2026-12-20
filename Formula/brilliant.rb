class Brilliant < Formula
  desc "Brilliant CLI — local development, Git sync, migrations, deploys, and data explorer"
  homepage "https://brilliant.ai"
  version "0.1.8"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.8/brilliant-aarch64-apple-darwin.tar.gz"
      sha256 "e641dbf20badd9a1b954094b21e33f3dcbaa6e1566ada1c173f689305803c6ef"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.8/brilliant-x86_64-apple-darwin.tar.gz"
      sha256 "c01efe6b678d1a4c637687ac91a04e9f2ef72b28f8c2b35b43e621fbdadd81c3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.8/brilliant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "54a847dd365fcad9a80546f7201bca263c8187a614b4b57091e30a25f2f2365c"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.8/brilliant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3a94cb4e56df08663b7ad546a2f37fc007e9fb163f2fb1c8783070ac39583841"
    end
  end

  def install
    bin.install "brilliant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brilliant --version")
  end
end
