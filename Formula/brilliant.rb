class Brilliant < Formula
  desc "Brilliant CLI — local development, Git sync, migrations, deploys, and data explorer"
  homepage "https://brilliant.ai"
  version "0.1.5"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.5/brilliant-aarch64-apple-darwin.tar.gz"
      sha256 "b3d2ffbf8ae3334fc5c37408e521553fd12e3631a175384857a2832c513a94b1"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.5/brilliant-x86_64-apple-darwin.tar.gz"
      sha256 "98d284a1852f7fede63d8b3e10fe0dd14e8908f3a8944c6e00914f18b04b57f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.5/brilliant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "088a1334a067eb05d585134c4b5ae5687cf558dfbfe7f77e81942c42bf43be9c"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.5/brilliant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fdd5ada7a5c2ef6825ba8d2214a194df9f85cd107a4b3e559ced71b2e16d62cb"
    end
  end

  def install
    bin.install "brilliant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brilliant --version")
  end
end
