cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6479"
  sha256 arm:   "37b4273d8b716f780926a0ef48daa7943c26bc979a7cef76534af8090a859f9e",
         intel: "fa7e86f6bc3a17f1e4ec79205a4595a7518aa5107ae031e5038e6d5cdc63caf6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
