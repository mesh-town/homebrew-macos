class Townjump < Formula
  desc "Share a local port over a peer-to-peer tunnel; Rust port of Holesail"
  homepage "https://mesh-town.github.io/townjump/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/townjump/releases/download/v0.1.41/SHA256SUMS"
  sha256 "d37b199d1aa6e19a5b3fb3d7fcdcb4052b894e810957e3c8921acd216bc0ae5d"
  license "AGPL-3.0-only"

  depends_on :macos

  resource "binary" do
    on_arm do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.41/townjump-0.1.41-aarch64-apple-darwin.tar.gz"
      sha256 "5d62fb9fcc517d9b83a022210d7c515cb72467930f07e31efb2530ee0d89b5ba"
    end

    on_intel do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.41/townjump-0.1.41-x86_64-apple-darwin.tar.gz"
      sha256 "44cd42dc8a1d9eff04bc50ed813372d6b3d8c637c9782f6e1cae0b23bc924dbc"
    end
  end

  def install
    resource("binary").stage { bin.install "townjump" }
  end

  def caveats
    <<~EOS
      This package installs a command named `townjump`, so it does not
      collide with the npm package `holesail` (`npm i -g holesail`). The help
      and messages it prints still say `holesail`, as in the original.
      Unofficial Rust port, not affiliated with Holesail / LIVEPORT.
    EOS
  end

  test do
    assert_match "Holesail CLI", shell_output("#{bin}/townjump --help")
  end
end
