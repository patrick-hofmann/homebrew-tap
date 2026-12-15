class O365Cli < Formula
  desc "CLI tool for Microsoft 365 mail and calendar access via OAuth2"
  homepage "https://github.com/patrick-hofmann/o365-cli"
  version "2.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/patrick-hofmann/o365-cli/releases/download/v2.2.2/o365-cli-darwin-arm64"
      sha256 "6f2bd2a623463d3ab5e6358f79be392b82394b1e17f073c04eff57c807bd42de"
    else
      url "https://github.com/patrick-hofmann/o365-cli/releases/download/v2.2.2/o365-cli-darwin-amd64"
      sha256 "2e8455bb18e9d3c08056c4a0ab509044a107856436bb1dde48519084b1d7de43"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/patrick-hofmann/o365-cli/releases/download/v2.2.2/o365-cli-linux-arm64"
      sha256 "bdf3c2b12ac9f07063be465d9732760999055a61d61c3d7be30e4bed303df449"
    else
      url "https://github.com/patrick-hofmann/o365-cli/releases/download/v2.2.2/o365-cli-linux-amd64"
      sha256 "3b61ec61e16489a764f105570c205717ddc714e7407024a077667c0a1d3281cc"
    end
  end

  def install
    binary = Dir["o365-cli-*"].first || "o365-cli"
    bin.install binary => "o365-cli"
  end

  test do
    assert_match "o365-cli v2.2.2", shell_output("#{bin}/o365-cli version")
  end
end
