cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7835"
  sha256 arm:   "94290e0fc2b00e89e0831cf88bf4673d03c08fabe8c3a00c33012a76b7b45f79",
         intel: "6e0b2417c37b8e536112f5621904bea121ca01f42dd0c582511a1658135ad7a6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
