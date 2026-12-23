# Generated from meshtown.rb by scripts/twin.sh: edit meshtown.rb, then run the script.
class MeshTown < Formula
  desc "Reach the services on your devices from anywhere, no central server or accounts"
  homepage "https://mesh-town.github.io/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.703/SHA256SUMS"
  sha256 "61bd44fdc469d9c584dba270d429affae011290b4b2c6a6285cca766c9daad62"
  license "AGPL-3.0-only"

  depends_on :macos

  on_arm do
    resource "app" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.703/MeshTown-macos-arm64-0.3.703.zip"
      sha256 "01cdb3f6c90f803068bc719a7956dfe5db47df4dc6fae39e71de4ae512863d82"
    end

    resource "cli" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.703/meshtown-cli-0.3.703-aarch64-apple-darwin.tar.gz"
      sha256 "1c37fae519bdf7030140adee8fef23e5607ae91ecb3ab98e55c070dcb80968b8"
    end
  end

  on_intel do
    resource "app" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.703/MeshTown-macos-x86_64-0.3.703.zip"
      sha256 "edb111e3b8bdeb4d26260cc21e6eebf2c5cd57dcb8bc2ccabd2c7365c9967a0c"
    end

    resource "cli" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.703/meshtown-cli-0.3.703-x86_64-apple-darwin.tar.gz"
      sha256 "de1ef78e51cf15bbd50ef4a7f89819f3c83f4734f21a130f0c696730d7e94ad4"
    end
  end

  conflicts_with "mesh-town/macos/meshtown", because: "it is the same app under another name"

  def install
    resource("app").stage { (prefix/"MeshTown.app").install Dir["*"] }

    (bin/"meshtown").write <<~SH
      #!/bin/sh
      app="#{opt_prefix}/MeshTown.app"
      if [ "$#" -eq 0 ]; then
        exec open "$app"
      fi
      exec "$app/Contents/MacOS/meshtown" "$@"
    SH
    chmod 0755, bin/"meshtown"

    resource("cli").stage { bin.install "meshtown-cli" }
  end

  def caveats
    <<~EOS
      The app is installed at:
        #{opt_prefix}/MeshTown.app

      Run `meshtown` to start the menu bar icon, or `meshtown --help` for the command line help.

      Run `meshtown-cli` to run the node in this terminal without the menu bar icon; Ctrl+C stops it.
      It shares its settings with the app, so do not run both at the same time.

      `brew upgrade` does not restart a running app: quit it from the menu bar icon,
      then run `meshtown` again.

      The build is ad-hoc signed and not notarized. Homebrew does not set the
      quarantine flag, so Gatekeeper shows no prompt. No root access is needed
      unless you turn on VPN mode: then the app asks for the administrator
      password once and installs a background service for the VPN.

      If you turned on VPN mode, remove its service before `brew uninstall`:
        meshtown tunnel-service uninstall

      Settings and logs are kept in:
        ~/Library/Application Support/meshtown/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/meshtown --version")
    assert_match version.to_s, shell_output("#{bin}/meshtown-cli --version")
  end
end
