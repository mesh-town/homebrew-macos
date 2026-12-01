class Townjump < Formula
  desc "Share a local port over a peer-to-peer tunnel; Rust port of Holesail"
  homepage "https://mesh-town.github.io/townjump/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/townjump/releases/download/v0.1.35/SHA256SUMS"
  sha256 "7e9ad070bece8db3c4b95bf01e75f29b70d7ba8f948a0526594de92bc25bc95a"
  license "AGPL-3.0-only"

  depends_on :macos

  resource "binary" do
    on_arm do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.35/townjump-0.1.35-aarch64-apple-darwin.tar.gz"
      sha256 "7d92a1e226492e54d00eda15d7808bb045da52d235bdaafe8e640107b2c56a6b"
    end

    on_intel do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.35/townjump-0.1.35-x86_64-apple-darwin.tar.gz"
      sha256 "7d2b71c02e59857633d2d9c2fa6aee535f72db4c6e48f9b87c0634ba24c4edc9"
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
