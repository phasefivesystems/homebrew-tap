class JumpCliCanary < Formula
  desc "CLI tool and MCP server for Jump Desktop remote control"
  homepage "https://jumpdesktop.com"
  version "10.18.44"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.44_darwin_arm64.tar.gz"
      sha256 "b22f99868312aa777c9273e6bcd3782cd0bff52071b7d0d9fe912fa284412975"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.44_darwin_amd64.tar.gz"
      sha256 "c7c52f16b9c3cb585d591d0cf638b299a03f4683a6c99a045deb1d5c98c70cfe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.44_linux_arm64.tar.gz"
      sha256 "290b675a2fd905f934ed42444eff0f22038539fb8259f292d1f1c91773c828a5"
    else
      url "https://jumpdesktop.com/downloads/cli/jump-cli_10.18.44_linux_amd64.tar.gz"
      sha256 "eb0493844c7c14a28abae426ad4cdf29e6d0f84d9d35d29fe01d023ce9190221"
    end
  end

  def install
    bin.install "jump-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jump-cli version")
  end
end
