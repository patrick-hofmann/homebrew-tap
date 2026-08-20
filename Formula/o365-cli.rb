class O365Cli < Formula
  desc "CLI tool for Microsoft 365 mail and calendar access via OAuth2"
  homepage "https://github.com/patrick-hofmann/o365-cli"
  version "2.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/patrick-hofmann/o365-cli/releases/download/v2.1.1/o365-cli-darwin-arm64"
      sha256 "885c91bc3727d18a95ce5bdecd284a1f9dc96c596ebe8b67a05a3214a8842477"
    else
      url "https://github.com/patrick-hofmann/o365-cli/releases/download/v2.1.1/o365-cli-darwin-amd64"
      sha256 "e8b9068c863e615bcb2afc912b8545771d9f6b8672ed87ad0abeb9e61523cd8a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/patrick-hofmann/o365-cli/releases/download/v2.1.1/o365-cli-linux-arm64"
      sha256 "46ae1183e430153dcaccb2dd68fde26bbffde74cf843f85b428c2fa042c5483c"
    else
      url "https://github.com/patrick-hofmann/o365-cli/releases/download/v2.1.1/o365-cli-linux-amd64"
      sha256 "f72c8414cf6c76d7dec2808b149117f08e13646bff62911e92f16f41d6c5ac41"
    end
  end

  def install
    binary = Dir["o365-cli-*"].first || "o365-cli"
    bin.install binary => "o365-cli"
  end

  test do
    assert_match "o365-cli v2.1.1", shell_output("#{bin}/o365-cli version")
  end
end
