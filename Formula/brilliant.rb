class Brilliant < Formula
  desc "Brilliant CLI — local development, Git sync, migrations, deploys, and data explorer"
  homepage "https://brilliant.ai"
  version "0.1.3"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.3/brilliant-aarch64-apple-darwin.tar.gz"
      sha256 "5506478aeba9c2c509e360f5e757aa943b307164142fbe1e40197064a156db5a"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.3/brilliant-x86_64-apple-darwin.tar.gz"
      sha256 "1f017bde63ab0f362175b0c3879ccfffc766b012d06e7d5148f21a128b079b65"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.3/brilliant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "904b8294692fed42e638a1b76320c9d7d5991e36ac1625bc28fa8d16634e1aca"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.3/brilliant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e9d2b21544335213df9c187dda11ba42670b2cba05b739a81f51021d6d02704"
    end
  end

  def install
    bin.install "brilliant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brilliant --version")
  end
end
