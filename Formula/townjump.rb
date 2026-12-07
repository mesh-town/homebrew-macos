class Townjump < Formula
  desc "Share a local port over a peer-to-peer tunnel; Rust port of Holesail"
  homepage "https://mesh-town.github.io/townjump/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/townjump/releases/download/v0.1.59/SHA256SUMS"
  sha256 "8a9fab27c8b28226087eb7c8a942a083c3eb85cadb8960583e4b5477e3ea6d14"
  license "AGPL-3.0-only"

  depends_on :macos

  resource "binary" do
    on_arm do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.59/townjump-0.1.59-aarch64-apple-darwin.tar.gz"
      sha256 "479660cf05d1db23894110839961186241954eeb89c3d9f7a3732ce15a147482"
    end

    on_intel do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.59/townjump-0.1.59-x86_64-apple-darwin.tar.gz"
      sha256 "8626ba42e3e12c9edf28188215de6d78b71516940da0dcee51e9582d7230b8bf"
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
