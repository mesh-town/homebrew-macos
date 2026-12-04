class Townjump < Formula
  desc "Share a local port over a peer-to-peer tunnel; Rust port of Holesail"
  homepage "https://mesh-town.github.io/townjump/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/townjump/releases/download/v0.1.44/SHA256SUMS"
  sha256 "d2f921b8a5cf64b7a9c3cdbb6ae352e40655aafab1c546480ff8728ec83d89b5"
  license "AGPL-3.0-only"

  depends_on :macos

  resource "binary" do
    on_arm do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.44/townjump-0.1.44-aarch64-apple-darwin.tar.gz"
      sha256 "cc635850289525fc45b7552e8d24864f84b6b7a5bc8d9ea007b8fd21b9f5f578"
    end

    on_intel do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.44/townjump-0.1.44-x86_64-apple-darwin.tar.gz"
      sha256 "de1544f08d06bf27176af0f30eb77d37949c8fac3e1dac3d4c90bd6b320d91f6"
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
