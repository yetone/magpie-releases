cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7866"
  sha256 arm:   "f162da808d7a3403c0a38006a0928cd82c7df208746217d3f9c2e974f7a5ae2d",
         intel: "dd3182b8fb5545f567d24a3d5df46dea985d5ed677fae51a28e0b6cfecaa6e59"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
