class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.18.40"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.40_darwin_arm64.tar.gz"
      sha256 "c75710b4c45b85d492b31520885a9ce40865cceef3a05c14e314005d853176ca"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.40_darwin_amd64.tar.gz"
      sha256 "12176b5bf2da7c45d00bb8dbd4a50d2319c1da9dc89f075de1ba5cd9b905414d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.40_linux_arm64.tar.gz"
      sha256 "c3f8345f3ae9a45e30262cdff8e2be8b84e1bd00cdbdf055c927dda1cb890a65"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.40_linux_amd64.tar.gz"
      sha256 "0781cc30a4dc6f72c91c5724292a47acabe7be42be559dbeaff262699eb9a005"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
