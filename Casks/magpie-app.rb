cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7543"
  sha256 arm:   "be47194cd90b44ab69128c4490acb8bdfb440776bc423c32fad4b5cb9e5f04cc",
         intel: "037bdd445a69eeae5f68a6ef5d6b8196f467b5cc27f9194ac10b1f2850058bba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
