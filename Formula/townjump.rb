class Townjump < Formula
  desc "Share a local port over a peer-to-peer tunnel; Rust port of Holesail"
  homepage "https://mesh-town.github.io/townjump/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/townjump/releases/download/v0.1.48/SHA256SUMS"
  sha256 "9590b4cb910310415de65a97e4138e6d3c0bbbb004106cda2c57931b1fdd865e"
  license "AGPL-3.0-only"

  depends_on :macos

  resource "binary" do
    on_arm do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.48/townjump-0.1.48-aarch64-apple-darwin.tar.gz"
      sha256 "b655f2bfb4b452599d3a0497a5ab32029ef0fa289809a0b373d4cd8ba1bd50b9"
    end

    on_intel do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.48/townjump-0.1.48-x86_64-apple-darwin.tar.gz"
      sha256 "4830732982010843fdbdd2524ac970ed07d669aa50a83d96a075bc2d97a8de10"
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
