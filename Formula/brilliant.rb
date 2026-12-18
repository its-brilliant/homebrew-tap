class Brilliant < Formula
  desc "Brilliant CLI — local development, Git sync, migrations, deploys, and data explorer"
  homepage "https://brilliant.ai"
  version "0.1.4"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.4/brilliant-aarch64-apple-darwin.tar.gz"
      sha256 "5833f49f14563151c24e22cbc1498e875783b63178c3560a742aee141845af56"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.4/brilliant-x86_64-apple-darwin.tar.gz"
      sha256 "976e3a8f423a380e954ec66569ac1ecb0e48e01d3fb7e9a6c8a96d2b4e580622"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.4/brilliant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "847f424ab6e52b7976295fb1fc5fc3eb9db7ef2e35d0fa572c404988fef71324"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.4/brilliant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "453a19993e4548c3f5399b44e998d84b469f98f864b1579a860da0b95a8e6040"
    end
  end

  def install
    bin.install "brilliant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brilliant --version")
  end
end
