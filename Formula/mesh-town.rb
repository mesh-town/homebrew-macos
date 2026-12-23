# Generated from meshtown.rb by scripts/twin.sh: edit meshtown.rb, then run the script.
class MeshTown < Formula
  desc "Reach the services on your devices from anywhere, no central server or accounts"
  homepage "https://mesh-town.github.io/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.704/SHA256SUMS"
  sha256 "f74ac1bd3db68b15664c7f6fa1eb9ec4d739d5e27c547ac0dcdb65e74592fe94"
  license "AGPL-3.0-only"

  depends_on :macos

  on_arm do
    resource "app" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.704/MeshTown-macos-arm64-0.3.704.zip"
      sha256 "dd7d99c7605c55cce82fcdbce057d66146404b7889a2cc3d23a9adc4ce1a56fc"
    end

    resource "cli" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.704/meshtown-cli-0.3.704-aarch64-apple-darwin.tar.gz"
      sha256 "47559d56307a04a8c47ff111551c44619b15b8856efbfad2aef85d0d2dc78df5"
    end
  end

  on_intel do
    resource "app" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.704/MeshTown-macos-x86_64-0.3.704.zip"
      sha256 "82120bb1b72eb4b97e68233c15591a7e3e51d0941ef84a86e1009f1a240212ca"
    end

    resource "cli" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.704/meshtown-cli-0.3.704-x86_64-apple-darwin.tar.gz"
      sha256 "29dd0370280a21242da982ac246c8417c656ad37d93d339353c69e925fbf0dc4"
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
