class Brilliant < Formula
  desc "Brilliant CLI — local development, Git sync, migrations, deploys, and data explorer"
  homepage "https://brilliant.ai"
  version "0.1.0"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.0/brilliant-aarch64-apple-darwin.tar.gz"
      sha256 "308de5f3df1a7a6a624ba262b90de38e7020f9108a5ee010cf4c1753e4218976"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.0/brilliant-x86_64-apple-darwin.tar.gz"
      sha256 "cb8e968be3583566d043aa2a9e2c3bf9ef4f13fe8e046ca1a94ed587775a6d95"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.0/brilliant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b8a4c513e2710521a9b45d8f80ed749bd0d0ed733ab2505f79abdf4130cc03ea"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.0/brilliant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "55c057be505afd1c612237e55ef1bbb2f9c0af221e1c2fe342760a81e2cd9bb2"
    end
  end

  def install
    bin.install "brilliant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brilliant --version")
  end
end
