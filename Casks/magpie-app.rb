cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6241"
  sha256 arm:   "18a57a0bfefba2385a13d2a3ce0ad07a1fc57333c68453b6dec16e1495cc9bdf",
         intel: "310e160bd5d9f896875062d15299f4f5343d1b53ea30eb02735ba8ec7ce74c9b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
