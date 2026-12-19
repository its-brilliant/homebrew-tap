class Brilliant < Formula
  desc "Brilliant CLI — local development, Git sync, migrations, deploys, and data explorer"
  homepage "https://brilliant.ai"
  version "0.1.7"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.7/brilliant-aarch64-apple-darwin.tar.gz"
      sha256 "5e867cea409fa4f9172d45e311bf7f3f0108e18cbec1bf1c757590d9fecd1874"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.7/brilliant-x86_64-apple-darwin.tar.gz"
      sha256 "35f1fbd44b7330fc4ca8ba32d0ebc7b856467f8aaa33de0c8ef7d28056663778"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.7/brilliant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78298694bc4228a495630cf5f012a4e83598b3cdf8cbf8d8e7599c976ab52e79"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.7/brilliant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32ab2df3828950244a969902f528c3c8297d064d4a8997371e8c250188fb920d"
    end
  end

  def install
    bin.install "brilliant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brilliant --version")
  end
end
