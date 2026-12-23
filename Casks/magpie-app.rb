cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7154"
  sha256 arm:   "d59f571d4160798ed2328edc1bbb89d5eb231dfbac990fdc27ba8e0fb859b631",
         intel: "40fed1862c2f0cc1139ad3768163b0a126bdc73cf1539dfe61d2c66922513d80"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
