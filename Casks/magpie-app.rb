cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5668"
  sha256 arm:   "f8eca5d5975d2d661ceae13022feb755c5b5b9fcfe808a72d17074ee7e557feb",
         intel: "aad4a7d96d0489d528ac99d4f01a2b360af0f10e12fe927096a285ed1d463b00"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
