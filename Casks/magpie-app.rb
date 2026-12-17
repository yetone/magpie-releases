cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6645"
  sha256 arm:   "d75ff21750c61e9b47ea3016d2f38d5a7b32ea88ce2535a6278529071329a3f7",
         intel: "c2ae27963fd558876ca2f43be3023226ccb895dae7273988b80e0c697339e5a2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
