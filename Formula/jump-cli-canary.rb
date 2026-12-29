class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.19.5"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.5_darwin_arm64.tar.gz"
      sha256 "eb9aa083e30c288f980bd4f6898fd6e4aaac9cb050d9f723d3f32bcd1b7ad479"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.5_darwin_amd64.tar.gz"
      sha256 "943a329bc67260c715f3a190ec66b4f59a4707b5c06f056d181ecc6830bb617e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.5_linux_arm64.tar.gz"
      sha256 "79da5ee05ac415c6e16f416089aafdb2ed2e34c2905518848210f6a29e819b87"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.5_linux_amd64.tar.gz"
      sha256 "818bc428733331d5f80685b514aae33cb8a846e15779f464c2bccb338215c7f0"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
