cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6060"
  sha256 arm:   "02b4a710fc2c6039c9b647fd42121115e09232864aa4e267e05c306908596c5f",
         intel: "64c87da8f5cc3d3d23299552d752fca08a7ed14616a3a33c50836485ecb4a6f7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
