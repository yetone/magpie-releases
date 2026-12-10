cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6079"
  sha256 arm:   "9edc8f98ee737ab4597ec82186af1e38b2d05b7680638a3a2a20f20191ef45b5",
         intel: "447c39ac79bc34fc34284df5b3ad49f08b289ee6854f1225b9c9ce6708acff4e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
