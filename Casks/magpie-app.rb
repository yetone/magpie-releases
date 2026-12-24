cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7518"
  sha256 arm:   "1450e860cde4b4cbf09bf92f25a640382caf05f0adbf1a738b1ed6b553459fb7",
         intel: "3e8aa56b5c2c1becb72b269a21b4597e7444f650703335b23af21697589b2bda"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
