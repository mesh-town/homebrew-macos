class Townjump < Formula
  desc "Share a local port over a peer-to-peer tunnel; Rust port of Holesail"
  homepage "https://mesh-town.github.io/townjump/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/townjump/releases/download/v0.1.33/SHA256SUMS"
  sha256 "19537f8d4875e3b292a560a3bb7ab4a615a2c37ecd3e4b074746723d590be378"
  license "AGPL-3.0-only"

  depends_on :macos

  resource "binary" do
    on_arm do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.33/townjump-0.1.33-aarch64-apple-darwin.tar.gz"
      sha256 "8ab545ab54ecd859c6287a2f7009a7cf876e3906d127c94ff0cd5d29045d02ca"
    end

    on_intel do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.33/townjump-0.1.33-x86_64-apple-darwin.tar.gz"
      sha256 "489bd861ae82293ada57db9f41196e37e7e382efa3b8ea3f466e05a68c381b15"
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
