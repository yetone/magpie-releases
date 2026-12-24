cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7534"
  sha256 arm:   "006ba42eea1a80d0daa6bec4015ed6cd7f8e5764c79449b57372c54d6b4c6b0d",
         intel: "8c595062d4b23712fe1cc57e8fcf60eb843296a773771ff43b98e39cd9d09435"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
