cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5526"
  sha256 arm:   "f99fd0d35af1b4df162ba5ff7f611d677743da92e07de1dd232b9a3393371bb7",
         intel: "7ace8b2961aed3f8d9ce0f05766a3c2ffcc1888d21115a6198b283d0c903fe56"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
