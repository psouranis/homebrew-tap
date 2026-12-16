class Harn < Formula
  desc "Profile manager for OpenCode harnesses, tools, MCP servers, and plugins"
  homepage "https://github.com/psouranis/harnesser"
  version "0.2.0"
  url "https://github.com/psouranis/harnesser/releases/download/v0.2.0/harn-x86_64-unknown-linux-musl.tar.gz"
  sha256 "21f3b930c1be5e669e4a51bd24d143fe0fdbe915b077fefcccda977a18ac6c32"
  license "MIT"

  depends_on :linux

  def install
    bin.install "harn"
    pkgshare.install "profiles"
  end

  def caveats
    <<~EOS
      harn looks for profiles in ~/.config/harnesser/profiles.
      If that directory does not exist, install the bundled defaults with:
        mkdir -p ~/.config/harnesser
        cp -R #{opt_pkgshare}/profiles ~/.config/harnesser/profiles
      Profiles are owned per machine; updates never overwrite them.
    EOS
  end

  test do
    assert_match "harn #{version}", shell_output("#{bin}/harn version")
  end
end
