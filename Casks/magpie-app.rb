cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5204"
  sha256 arm:   "3fe13e9d1db2f58153f81afc58ab09f6968a191a5831b1de54bff24ef18c5531",
         intel: "62b65b741e9bf8ed9950d6b460e1aa5d2d610aac96b6b0e3a289e9e449c0b9a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
