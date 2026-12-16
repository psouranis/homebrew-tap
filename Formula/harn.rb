class Harn < Formula
  desc "Profile manager for OpenCode harnesses, tools, MCP servers, and plugins"
  homepage "https://github.com/psouranis/harnesser"
  version "0.3.0"
  url "https://github.com/psouranis/harnesser/releases/download/v0.3.0/harn-x86_64-unknown-linux-musl.tar.gz"
  sha256 "9cd7806bc06624c5dcf974f748df459b6a9c0cde967a905670f69e6f829ee632"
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
