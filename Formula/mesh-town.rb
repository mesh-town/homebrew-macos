# Generated from meshtown.rb by scripts/twin.sh: edit meshtown.rb, then run the script.
class MeshTown < Formula
  desc "Reach the services on your devices from anywhere, no central server or accounts"
  homepage "https://mesh-town.github.io/"
  # The checksum list of the release pins the archives below.
  url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.499/SHA256SUMS"
  sha256 "4c4600c97e3df6c6abc3c0850f0ded2c85093f8e7f85ee52858d28591de7831f"
  license "AGPL-3.0-only"

  depends_on :macos

  on_arm do
    resource "app" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.499/MeshTown-macos-arm64-0.3.499.zip"
      sha256 "76027b7a7fa0fe24969169303d90f20da58d57aee04729041370cb86606c8915"
    end

    resource "cli" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.499/meshtown-cli-0.3.499-aarch64-apple-darwin.tar.gz"
      sha256 "12fc10adfde7f23b6d664590a54d81ed1afe25284b01b216b2fcaacbc116c0a9"
    end
  end

  on_intel do
    resource "app" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.499/MeshTown-macos-x86_64-0.3.499.zip"
      sha256 "d7c545c85da0c85526581d199365d5ec61b314842bdd14ce3e39fc812d1a133d"
    end

    resource "cli" do
      url "https://github.com/mesh-town/meshtown-dist/releases/download/v0.3.499/meshtown-cli-0.3.499-x86_64-apple-darwin.tar.gz"
      sha256 "bad27d684365efddae234fb4499b9be6392db768c4e576e0f46622885b899ae3"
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
      quarantine flag, so Gatekeeper shows no prompt. No root access and no
      background services are needed.

      Settings and logs are kept in:
        ~/Library/Application Support/meshtown/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/meshtown --version")
    assert_match version.to_s, shell_output("#{bin}/meshtown-cli --version")
  end
end
