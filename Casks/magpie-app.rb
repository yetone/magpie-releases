cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7873"
  sha256 arm:   "2e4cd0b010ea887a72eb240dfb63d4796fa73d90ba067e40331c6c19c15f8f65",
         intel: "5c039e4882b448a8cec42f23236d90c3b53262f86d947b63d8276288829e9f6b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
