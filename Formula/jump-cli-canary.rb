class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.18.37"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.37_darwin_arm64.tar.gz"
      sha256 "b2c2ea6214b0a7f2117e9c12dd3f3a6285fb8c8bdcccd4fa36279b9259defac5"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.37_darwin_amd64.tar.gz"
      sha256 "c5bdad38efb137411fc3a2730b4ba22d1e3f06cb98f42d983c269b170a64b267"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.37_linux_arm64.tar.gz"
      sha256 "58de0dae6e83a3c099e13067d8a63f89f0781fa23448e098a164607cb698bb30"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.37_linux_amd64.tar.gz"
      sha256 "9f21de0d0e0546b902ab72eca9b99bbe53a0b4ee34843b7a6840e05f38fa5888"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
