# Generated from meshtown.rb by scripts/twin.sh: edit meshtown.rb, then run the script.
class MeshTown < Formula
  desc "Reach the services on your devices from anywhere, no central server or accounts"
  homepage "https://mesh-town.github.io/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.749/SHA256SUMS"
  sha256 "8d8e913cf80e1d5d57ca4f79d77e6eb16057a6195ae05f7403ff7dd935392b1d"
  license "AGPL-3.0-only"

  depends_on :macos

  on_arm do
    resource "app" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.749/MeshTown-macos-arm64-0.3.749.zip"
      sha256 "02f58e769ada4f6359dd9c1b688af71850f757f8dbb100c72b826b296babcbb5"
    end

    resource "cli" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.749/meshtown-cli-0.3.749-aarch64-apple-darwin.tar.gz"
      sha256 "f56cf5deb8bfdceacd67d8c0b9016bbf3f455f229704e03e3565150c83bc5289"
    end
  end

  on_intel do
    resource "app" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.749/MeshTown-macos-x86_64-0.3.749.zip"
      sha256 "2195449399311956a1834c057a6e90620db5fe004b5913e302ca7df8fe9e4bb2"
    end

    resource "cli" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.749/meshtown-cli-0.3.749-x86_64-apple-darwin.tar.gz"
      sha256 "1a89cb086ad071bf4412ff855ee80115b4601520d4d696d04c326cbe120ed657"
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
