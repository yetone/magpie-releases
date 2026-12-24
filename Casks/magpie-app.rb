cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7503"
  sha256 arm:   "5b9e07af8037a660e8c83e004ea261f2791495e32bc86555876a1301a421ba00",
         intel: "c39eb4d9ff5781aafe5c9d8e942a9b33263ab1b2cff5b254e612b81a057b4ab3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
