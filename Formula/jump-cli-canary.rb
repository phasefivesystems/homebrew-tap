class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.18.35"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.35_darwin_arm64.tar.gz"
      sha256 "3de149337dd3638b28af0d20fb3e425fa6f817814b483cfc9e6c050fdb2efaa6"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.35_darwin_amd64.tar.gz"
      sha256 "520c18b91ac93e6d73075cd9cce3d07345b3307ccaf0e4e5413329eefb01fd33"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.35_linux_arm64.tar.gz"
      sha256 "fa9c2adac36ac8ec6af70b2ea503fcc414d04940ee2487989e1a10d00a7878d6"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.35_linux_amd64.tar.gz"
      sha256 "d3fb5300417918f43d446cb27219d94af0550ce3fb562168238d1016bef44584"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
