cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8176"
  sha256 arm:   "7824fb2c62a8d5941b44ae0fa979afec4e32a0c2ad8042c432cd621343c5a9b3",
         intel: "468e72f18b51b7a1df590adde410fc84aef6bdc476ccb97228aaf2fb08b6986e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
