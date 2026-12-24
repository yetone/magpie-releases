cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7488"
  sha256 arm:   "c02e1d8308d740b26e5b3e1b0b001087669ae54f98cb1c56c5267f6acd0915ba",
         intel: "d16e21b8ad47e5c80c261527cfe6b278d4940a21dc17bec832a81e0d10f40648"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
