class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.18.43"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.43_darwin_arm64.tar.gz"
      sha256 "d4c8c59243eb2929307c2c451b5fcace9ddff782ad02beeef340cc495e124c69"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.43_darwin_amd64.tar.gz"
      sha256 "290814bf0e63d3fc31b82530f74696e578ff681fbc0b3257e11594f594203670"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.43_linux_arm64.tar.gz"
      sha256 "55f60cf515db7e40227f30064e79a08019f50d4abc885cf11b79aa334c0f46a3"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.43_linux_amd64.tar.gz"
      sha256 "4a593688997baf29281ed724723b4cb2c1cf50d296a404b04cf735832d8dbb92"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
