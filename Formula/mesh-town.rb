# Generated from meshtown.rb by scripts/twin.sh: edit meshtown.rb, then run the script.
class MeshTown < Formula
  desc "Reach the services on your devices from anywhere, no central server or accounts"
  homepage "https://mesh-town.github.io/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.815/SHA256SUMS"
  sha256 "20670f5f1fbb300512469caea6b4c21a33628c760ea9d63bc0c9a67e5178e02c"
  license "AGPL-3.0-only"

  depends_on :macos

  on_arm do
    resource "app" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.815/MeshTown-macos-arm64-0.3.815.zip"
      sha256 "d1b2f2016c67fb016cd8070914baff2f3cef8778c52f29390a9c95764c7e4706"
    end

    resource "cli" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.815/meshtown-cli-0.3.815-aarch64-apple-darwin.tar.gz"
      sha256 "2428fa5b614d5c776f47ad3039a6066e2f478bea6affe1d4188359cf6ec667c3"
    end
  end

  on_intel do
    resource "app" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.815/MeshTown-macos-x86_64-0.3.815.zip"
      sha256 "be07882997c570c25103a528efb8219aaed5c45e97697cb53a820efe8a461f45"
    end

    resource "cli" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.815/meshtown-cli-0.3.815-x86_64-apple-darwin.tar.gz"
      sha256 "5dbcde6b93656549c712d331a697270e57b68f3d77efb89743b4832c45bef868"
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

      Run `meshtown-cli run` to run the node in this terminal without the menu bar icon; Ctrl+C stops it.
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
