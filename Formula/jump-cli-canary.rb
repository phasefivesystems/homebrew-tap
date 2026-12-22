class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.19.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.0_darwin_arm64.tar.gz"
      sha256 "dd864f750e1a8b4129a5b07213ca4f90c6f06f56cba5526e16ef13a068dc2a95"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.0_darwin_amd64.tar.gz"
      sha256 "c93174728d8bd5cd91f7d4ee077c135eabdbd70cba30561ada134b9fe021d1a5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.0_linux_arm64.tar.gz"
      sha256 "da4d9ec0b15c462ec0d2405db9ffc55c3ef2f377dfec6af84d7a3769a4ed118c"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.0_linux_amd64.tar.gz"
      sha256 "ada9b39bea68361678b468ab53b8bb96b5e7e77966c4f0627a104ac6328eb5a1"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
