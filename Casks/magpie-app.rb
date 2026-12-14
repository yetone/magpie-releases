cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6455"
  sha256 arm:   "ddb651eaf3fd883b6662cbc9d05b9dfcabcf4c69ba875d5b4ddd3560ac0b13e9",
         intel: "8ccf2a9cee4b6c6eb17d02c5c428051c5db7768c730a260389ec56eeb0fccc6f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
