class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.19.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.1_darwin_arm64.tar.gz"
      sha256 "c599dccd138df9388bab3f22e624878d4176477e1649b63a83f560081c49bb6f"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.1_darwin_amd64.tar.gz"
      sha256 "a0760b934006e3965a80353926eb9b89155ff810a1070b13faaf3a705043b404"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.1_linux_arm64.tar.gz"
      sha256 "50b12d1472ac58064bc995481aef17aeaba253f348dc103cebd04673b7bb34f2"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.19.1_linux_amd64.tar.gz"
      sha256 "5197731fefd3b7f896e29d35293bcc315d9526300efb59ab70cc955b3d7205ed"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
