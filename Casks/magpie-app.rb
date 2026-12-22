cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7066"
  sha256 arm:   "7c14d7085c25f4cffb9f9653007c3a3eed9890d79e9c97efb857b7056a5b640c",
         intel: "0b8b01b039ba721ae265ea909527ddbf26a00264cc207256252ffc24aaf915ef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
