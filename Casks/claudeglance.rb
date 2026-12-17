cask "claudeglance" do
  version "1.11.0"
  sha256 "c44768c7449f69b2e7cfaddd0dc1ba0c98e98ca92ef983d94ec5b3c9b175f7a7"

  url "https://github.com/workshop144/claudeglance/releases/download/v#{version}/ClaudeGlance.dmg"
  name "ClaudeGlance"
  desc "macOS menu bar app showing Claude.ai plan usage in real time"
  homepage "https://github.com/workshop144/claudeglance"

  depends_on macos: :ventura
  auto_updates true

  app "ClaudeGlance.app"

  uninstall quit: "io.github.broots144.ClaudeGlance"

  zap trash: [
    "~/Library/Preferences/io.github.broots144.ClaudeGlance.plist",
    "~/Library/Application Support/ClaudeGlance",
    "~/.claudeglance",
  ]
end
