cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7799"
  sha256 arm:   "0d268b25e1ef0faed54619a59fc64559ab1c05ab54243e1d5d33e9b1670c6df1",
         intel: "2da0eeeb1783563e115949cc1b09c09b165a8ae917671b6ce2ebff6e5e08683f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
