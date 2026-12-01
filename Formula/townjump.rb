class Townjump < Formula
  desc "Share a local port over a peer-to-peer tunnel; Rust port of Holesail"
  homepage "https://mesh-town.github.io/townjump/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/townjump/releases/download/v0.1.36/SHA256SUMS"
  sha256 "bfeb14018002d8156966f893f65137cd9875869028d31c9d814e4d622e30f6e4"
  license "AGPL-3.0-only"

  depends_on :macos

  resource "binary" do
    on_arm do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.36/townjump-0.1.36-aarch64-apple-darwin.tar.gz"
      sha256 "c9b93d4748e052df25e7277621b04f512d05636eb336cecac7b04c85843f475b"
    end

    on_intel do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.36/townjump-0.1.36-x86_64-apple-darwin.tar.gz"
      sha256 "8aac799de45f895385ee4c3b30e45121e69d90f2a2afed1359a30848c543be60"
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
