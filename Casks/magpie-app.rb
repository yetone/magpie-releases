cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6817"
  sha256 arm:   "6acd59fd977f89efc59748bb9cea565608efac69056a476ae249a176b8c9e7a4",
         intel: "72dbda24985bca4d04d9f8c51b022c6f306a0426ab68201a00ff3d0532364dd0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
