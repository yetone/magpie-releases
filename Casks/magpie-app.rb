cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6875"
  sha256 arm:   "6fca452cd9ec7b4481a5d4107c17f71a8bf49fd2e2f017af87db10b1f52b82ba",
         intel: "9191446edfcdfd88ed3a62bae4219c6e6470dd1689a77a1c6143895886e35163"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
