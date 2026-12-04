cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5623"
  sha256 arm:   "b23e3a18a9fce8e5e58151ee5655dae92f7c49db3663bd7f3a81c9ac9f851518",
         intel: "64abea327240e892d6da3f0505e7a2da63374e2f2ff1ea73a847240f11c6f6ed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
