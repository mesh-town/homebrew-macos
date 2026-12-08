class Townjump < Formula
  desc "Share a local port over a peer-to-peer tunnel; Rust port of Holesail"
  homepage "https://mesh-town.github.io/townjump/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/townjump/releases/download/v0.1.62/SHA256SUMS"
  sha256 "4456264dbfebf96cdd6c110f5c8dd45339cd56fefec23fecc06523fa6f9d358f"
  license "AGPL-3.0-only"

  depends_on :macos

  resource "binary" do
    on_arm do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.62/townjump-0.1.62-aarch64-apple-darwin.tar.gz"
      sha256 "bc81509e72f9b05c0e17493ab861d65e01d62d12acf740c731c10dcdd0b56936"
    end

    on_intel do
      url "https://github.com/mesh-town/townjump/releases/download/v0.1.62/townjump-0.1.62-x86_64-apple-darwin.tar.gz"
      sha256 "062d1bdc43b2df86f0747e36df7f4a0bf0e371affdfb74a1a8fd269cebb6d571"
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
