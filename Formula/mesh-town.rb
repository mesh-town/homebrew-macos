# Generated from meshtown.rb by scripts/twin.sh: edit meshtown.rb, then run the script.
class MeshTown < Formula
  desc "Reach the services on your devices from anywhere, no central server or accounts"
  homepage "https://mesh-town.github.io/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.775/SHA256SUMS"
  sha256 "d0bd81aad96a4f5d096d570377d1106328219bf2a7645d3b1a231343d27404a5"
  license "AGPL-3.0-only"

  depends_on :macos

  on_arm do
    resource "app" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.775/MeshTown-macos-arm64-0.3.775.zip"
      sha256 "0c4e772aa96651eeba7e858fba85911ec09a96aa674fe9d3798e643340125f55"
    end

    resource "cli" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.775/meshtown-cli-0.3.775-aarch64-apple-darwin.tar.gz"
      sha256 "584b837f5a6b2b0235d1b14342e721ce7b21f506ad474b24920018615ae8f1b5"
    end
  end

  on_intel do
    resource "app" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.775/MeshTown-macos-x86_64-0.3.775.zip"
      sha256 "83388f647c6f074a819ebd7a296c1c25b53cea1697d73541a8abf7f89ba2620e"
    end

    resource "cli" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.775/meshtown-cli-0.3.775-x86_64-apple-darwin.tar.gz"
      sha256 "ec52bf11991cf552d050eabe27cbdca94507c40c78c951034d20f168be0c1312"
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
