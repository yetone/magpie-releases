cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7110"
  sha256 arm:   "617db4172d2f3b57d4cb3841c8415b3b4ac976223ad793b54e78bf3160411e33",
         intel: "a25361aa7cdd6e2c1dabf71c25924ce9771fc5e5080be54e0d55b2f6ec087d39"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
