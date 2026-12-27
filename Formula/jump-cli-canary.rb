class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.19.3"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.3_darwin_arm64.tar.gz"
      sha256 "e82ef4606a7432fdfa836a3cab7ebfcb26c3823e7563da9370f9cd206a4bc488"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.3_darwin_amd64.tar.gz"
      sha256 "3fbe2dd48a81162c083c2182f30502eb01ce51b604837a2c9bb249299071979b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.3_linux_arm64.tar.gz"
      sha256 "ce19b1d562abc9aba6f046130e1fede53a91b10a4318b7e0874cfb93a0e5cdb4"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.3_linux_amd64.tar.gz"
      sha256 "6a5e9d9760a38f355d3886f93c90292aeb77629d67d7012f512e3c5cd72e7949"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
