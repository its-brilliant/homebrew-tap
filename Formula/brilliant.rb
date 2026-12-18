class Brilliant < Formula
  desc "Brilliant CLI — local development, Git sync, migrations, deploys, and data explorer"
  homepage "https://brilliant.ai"
  version "0.1.2"
  license "Proprietary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.2/brilliant-aarch64-apple-darwin.tar.gz"
      sha256 "0b65b518cc44b660b3238d8b020256ca92a34dea01c1edb783c36be2e1d7fc9a"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.2/brilliant-x86_64-apple-darwin.tar.gz"
      sha256 "410d8c273f3dafd28db5334756fecb0e1146d599ba0c181c186230fd42a5a1ad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.2/brilliant-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca7f63a56dbb593add65ba2481db1970bcd5b3685a8a71dd64f0100e704d4b03"
    else
      url "https://github.com/its-brilliant/homebrew-tap/releases/download/cli-v0.1.2/brilliant-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf3f8b53411bf2d946970c00c251b283ef14eea80ae47ea903153fa23ab1adae"
    end
  end

  def install
    bin.install "brilliant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brilliant --version")
  end
end
