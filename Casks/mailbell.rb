cask "mailbell" do
  version "0.0.9"
  sha256 "939f7772fd72f7b46e742004b86cbab46261c31add93b5aa28e5b474a0732b39"

  url "https://github.com/workshop144/mailbell-dist/releases/download/v#{version}/Mailbell-#{version}-arm64.dmg"
  name "Mailbell"
  desc "Menu bar notifier for Gmail, signed and notarized Workshop 144 build"
  homepage "https://github.com/workshop144/mailbell-dist"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Mailbell.app"

  uninstall quit: "dev.workshop144.mailbell"

  zap trash: "~/Library/Preferences/dev.workshop144.mailbell.plist"
end
