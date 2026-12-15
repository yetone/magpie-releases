cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6552"
  sha256 arm:   "44637157edcb7d1965c2390067e63dbb6f2ae469d93c81306890b416813c7a1a",
         intel: "c4c877af0921757cd5c36ea1cc86c31b3c9b1a0f3c02d2ad752275072cafed3e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
