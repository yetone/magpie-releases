cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5870"
  sha256 arm:   "3ba7190fe93fab431dac3559ec26aae7a5020f235c1491c05f5decc5babd4b17",
         intel: "739628a56507e961c9bc386908ff48bae8da1f7c462380ab0ec2bf8d7327c3f9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
