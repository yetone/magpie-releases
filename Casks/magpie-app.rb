cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7525"
  sha256 arm:   "3a51bc7bfed8b92b2771703f9e2f0e62e63a611370835330b3d6362b616ef967",
         intel: "ea0c57562b42c75dab8eaa6f9c19499af813ece57ea530bb44b697538dc68364"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
