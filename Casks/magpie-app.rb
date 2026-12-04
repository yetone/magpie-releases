cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5595"
  sha256 arm:   "8fe9fbd667cbd4f9132153653f5d6c8739be6c043be3863c6ecfdf67ed99b550",
         intel: "d9236538661fbbf846a892a53f7c80aac43484f0c9cdad7d920a5be88e1df991"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
