class Harn < Formula
  desc "Profile manager for OpenCode harnesses, tools, MCP servers, and plugins"
  homepage "https://github.com/psouranis/harnesser"
  version "0.1.0"
  url "https://github.com/psouranis/harnesser/releases/download/v0.1.0/harn-x86_64-unknown-linux-musl.tar.gz"
  sha256 "aecf829290bbd1ea19ed239ce5d43d6a3a4f9f063bfcb53b1429129acc8eaed8"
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
