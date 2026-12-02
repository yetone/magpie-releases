cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5402"
  sha256 arm:   "a041f72bca934ff90d4e287bd40bd0618a33091c2b9dda81affc46d2f47b72a3",
         intel: "f48f1aab7539500fc030f0c49b3b0ebb6d59fe1b2841361ec6a240ba45dea4df"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
