class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.18.34"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.34_darwin_arm64.tar.gz"
      sha256 "99fd1eed3c0faa43e930341a38f186147923bed185edd3fc5cbe08af1a45ca98"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.34_darwin_amd64.tar.gz"
      sha256 "dbfd5e4acc66fabd5ad5e589d7b7ff3b187af24f63c99a830aad5ab50c5a2263"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.34_linux_arm64.tar.gz"
      sha256 "2dea81c5cc0003394dc29b899ceb99a2196c51b547776ea7e4b6115b844dc76e"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.34_linux_amd64.tar.gz"
      sha256 "04b99103ed7d3a87588a33fc216a23cb3319177074205d7816ef49980def704f"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
