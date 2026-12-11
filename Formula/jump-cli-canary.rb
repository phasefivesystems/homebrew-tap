class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.18.38"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.38_darwin_arm64.tar.gz"
      sha256 "d6101337d6d91fbb6b09b4dc0bd82642a9569cd9d9ff83cdf955ccc7969d4884"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.38_darwin_amd64.tar.gz"
      sha256 "194d22b5c941e7efe061e59a01c923d0595402fc8b787428056f1e2fc5965cbd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.38_linux_arm64.tar.gz"
      sha256 "d310e9f677d72cde90d73266e5c496f04f85e18a4d61b4fa2f257339525cc7cf"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.38_linux_amd64.tar.gz"
      sha256 "56ecf0996d4fcfa40c9277996d1a1c4943fb9f094cf04f590c7540e85bbe7a99"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
