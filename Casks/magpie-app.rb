cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6831"
  sha256 arm:   "de2b2dcb10dbb164df1e9eb5e14a432e9ef32ff56911016a0a548b565052666e",
         intel: "4e4c1abbc21e3b5c5b4817228d432c9e1934572dd56deb43e5d90a65706298e0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
