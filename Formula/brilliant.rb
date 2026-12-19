class Brilliant < Formula
  desc "Brilliant CLI — local development, Git sync, migrations, deploys, and data explorer"
  homepage "https://brilliant.ai"
  version "0.1.6"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.6/brilliant-aarch64-apple-darwin.tar.gz"
      sha256 "1e9e670d05ceac78464b53ef30d49a4769cac9428c9abec05be075c8b5df8289"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.6/brilliant-x86_64-apple-darwin.tar.gz"
      sha256 "61e848bc941c03f3d5a04027f5d87b3b89e5eaabdf9cf6dc0849f17d809b617b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.6/brilliant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f03c446bb8ab3733d204c6519c15e0e7116b6d7498f1ec3cefd29e2cbdbfe39a"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.6/brilliant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6bffb88577418a8cff23a95adbc5f4020de5fc231abcf777a0701fcfcfc8b61"
    end
  end

  def install
    bin.install "brilliant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brilliant --version")
  end
end
