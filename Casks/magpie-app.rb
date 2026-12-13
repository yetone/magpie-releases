cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6387"
  sha256 arm:   "2d1841446b254bf1436f3ad6e267f8a57dd170b8ca726efb2a4134b897b81a05",
         intel: "655ee1b27215721d667a2ef232cdbde022f84bf42260d86d6e321fde85e57ff7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
