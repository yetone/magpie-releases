cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5900"
  sha256 arm:   "0d1bd8096c012e841e50a3b1fb8a10d2ea3c4a66eb6f6579479ed703b996147b",
         intel: "43035ece0ccec5363aa5df42a9ed6db2b74eb04a21f900c3a014af1f0cd60d27"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
