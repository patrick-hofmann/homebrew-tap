class O365Cli < Formula
  desc "CLI tool for Microsoft 365 mail and calendar access via OAuth2"
  homepage "https://github.com/patrick-hofmann/o365-cli"
  version "2.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/patrick-hofmann/o365-cli/releases/download/v2.2.0/o365-cli-darwin-arm64"
      sha256 "652c5650ae497c52e299c1a9c4fa32b4a2635901b40061c143f18f607e8725f3"
    else
      url "https://github.com/patrick-hofmann/o365-cli/releases/download/v2.2.0/o365-cli-darwin-amd64"
      sha256 "d97a9585dcaf38d40030699a16df621e43f7f6bfdf55f95a06c48bf8d959f21e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/patrick-hofmann/o365-cli/releases/download/v2.2.0/o365-cli-linux-arm64"
      sha256 "54e973b86b22d0665dffe1a739958613389006a4e136003e5cfdb74910fec580"
    else
      url "https://github.com/patrick-hofmann/o365-cli/releases/download/v2.2.0/o365-cli-linux-amd64"
      sha256 "b3983452c822f225760f2b00b41aea7c56e6f88722f32254db5bb9eed58e8a03"
    end
  end

  def install
    binary = Dir["o365-cli-*"].first || "o365-cli"
    bin.install binary => "o365-cli"
  end

  test do
    assert_match "o365-cli v2.2.0", shell_output("#{bin}/o365-cli version")
  end
end
