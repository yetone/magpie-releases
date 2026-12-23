cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7299"
  sha256 arm:   "232dfe7313c16b0d60704a79304390c81bd534501fbe3cfc945363ec5b9e1bfc",
         intel: "62b9a0c61aa60b3a47dcda83771efb181d109f5b7814d3ae4a7af4980c2d8a9a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
