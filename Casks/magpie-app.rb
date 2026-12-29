cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8011"
  sha256 arm:   "365b169c1fcd680576fc28d59a9f0c402ef0852fac0c16f4835138efb07d6a68",
         intel: "19ba98180dc9246b0d8f77b4baea079f250beb874ffd3d5c14d54e21d243b641"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
