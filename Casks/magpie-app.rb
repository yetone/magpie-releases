cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5909"
  sha256 arm:   "0634239849b40ff6791c6578c6d3946105c80082314dec55133bdfef1dc142ab",
         intel: "85285ee637b5110b2b08330e8eea63a3f59686343a2512c3d675f928b985ed3b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
