cask "mailbell" do
  version "0.1.0"
  sha256 "b26124fa45b76704eee28222175cb3974044a6e05fba0eba4a6e07cce0d3eb68"

  url "https://github.com/workshop144/mailbell-dist/releases/download/v#{version}/Mailbell-#{version}-arm64.dmg"
  name "Mailbell"
  desc "Menu bar notifier for Gmail, signed and notarized Workshop 144 build"
  homepage "https://github.com/workshop144/mailbell-dist"

  conflicts_with cask: "samzong/tap/mailbell"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Mailbell.app"

  uninstall quit: "dev.workshop144.mailbell"

  zap trash: "~/Library/Preferences/dev.workshop144.mailbell.plist"
end
