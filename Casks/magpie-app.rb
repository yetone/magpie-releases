cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6380"
  sha256 arm:   "c6fcb70b068a3ebb9765d27a9a1185968a820cd8c1d36f0f141f40f0a56cc4f2",
         intel: "90d6ad1d5b9c0b6c0b5c54387f35a63c8401ad336b3f5e620a427b2674db5054"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
