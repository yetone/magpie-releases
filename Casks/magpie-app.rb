cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8263"
  sha256 arm:   "90441021c8ef2ce08099f1fbcad871f333127ae748c4578a4922edafe6932201",
         intel: "0f24c43e6798130dddda0c0b637db336e1180212ce9bb8c854c5203f52ad7c0f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
