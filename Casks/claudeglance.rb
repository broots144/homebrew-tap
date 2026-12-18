cask "claudeglance" do
  version "1.14.0"
  sha256 "33e75d0144b10e9d03a0b08a569dd03f96bbdb4b7ad1a5382a5d3853dad5a701"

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
