cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5110"
  sha256 arm:   "7d2787dd8cb27c293e80e8e0bad52da537d62e364fe9b2cd7c6adcc86284609e",
         intel: "bb7aaf9edc646132e898216b03ac4784eb28de2a705e8a8eb349e2fc4a37f28d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
