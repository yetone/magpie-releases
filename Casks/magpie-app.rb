cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6656"
  sha256 arm:   "12702db39e00550ffb81a6d2c539083560c47789f5c598e2749473354623ca0f",
         intel: "bd99c0179750d842bbf6a4a888f1191c74a86e5e23686e58e6e85853acac00a3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
