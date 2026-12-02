class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.18.30"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.30_darwin_arm64.tar.gz"
      sha256 "978312015f0764c9ceb0865208ef3d251a695302726c46fb2965905a9a36a382"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.30_darwin_amd64.tar.gz"
      sha256 "1d8b497cc61360ebc8c819257ffe0aa2ebc9820b5e6b73ec0c70bd73343033d0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.30_linux_arm64.tar.gz"
      sha256 "55fa021416405861cb994cdf922bdd9130e883fcc2708f637df82a075acbbe53"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.30_linux_amd64.tar.gz"
      sha256 "cc5f2912965d72957d4711b8ab49bb48e00e13b5d0ab0d1ec56150b6e3a07648"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
