cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6682"
  sha256 arm:   "6cc91a339b24fdf893fa422ce67032eab891b23edf1e76d768179f3c4b9118c2",
         intel: "23ddc9e1c1eeca434ab40aced06bc32f769cb07b382cf92977e4e3c2bbcfd2bc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
