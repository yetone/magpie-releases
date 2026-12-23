cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7136"
  sha256 arm:   "f5c41d3393be8e41eeaeb7e88b96c8179a1c04bdf6bce5e9e7726bc2abbb9707",
         intel: "17e584adc5ba1a1ad83fdeb6653ba493e11d70f1362f9703bf2b67a0e6649431"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
