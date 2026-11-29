cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5124"
  sha256 arm:   "033b01537d712042668126b1855b3a11990c2e2dca6e16f42f39b1cbb4e11003",
         intel: "151f09e7e0c997e98a82d54c691932e864da1dd236dae6b766cfa19eba15cf14"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
