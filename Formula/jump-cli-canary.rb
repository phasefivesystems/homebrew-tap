class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.19.6"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.6_darwin_arm64.tar.gz"
      sha256 "2d212d836f13798a1c4cfa737b414687b8bad5753f19dc67774099c4262a6c6f"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.6_darwin_amd64.tar.gz"
      sha256 "4c1252c87f3ebaf1675fd648f8452e026d69eda8ecee45e2ed949e67d1e40e70"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.6_linux_arm64.tar.gz"
      sha256 "b9eb21477b5252909cd3580962113064cf90f7068374e2e722d973e6a275d9e8"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.6_linux_amd64.tar.gz"
      sha256 "09f1c6f9655ae8902e559944efbc2a00255e69b0a6021084930f7a78eda65462"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
