cask "mailbell" do
  version "0.0.4"
  sha256 "e128c7b34f44b1e3bdc0a911d21ecea5718776d2292fb83c9504ac4bd9e7800e"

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
