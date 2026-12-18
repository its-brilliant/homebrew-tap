class Brilliant < Formula
  desc "Brilliant CLI — local development, Git sync, migrations, deploys, and data explorer"
  homepage "https://brilliant.ai"
  version "0.1.1"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.1/brilliant-aarch64-apple-darwin.tar.gz"
      sha256 "4a933c94e15c89c01f45f9abfee789ac6caafcec4b9c021ce996c3ca51ef43c7"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.1/brilliant-x86_64-apple-darwin.tar.gz"
      sha256 "da479878be492244440a5aa11187917229c04f1ab6ad60d88d42ce4a2e95c8dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.1/brilliant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b867993d9968fb6c3c2089dc9512a16b2b5a2c59a0c1936ab52e4d0dd776bae2"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.1/brilliant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22b50303664bb3c6434c72a7219e4dd2e4fd10013d84d200de9ce8f15c50339a"
    end
  end

  def install
    bin.install "brilliant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brilliant --version")
  end
end
