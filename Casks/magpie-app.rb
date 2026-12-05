cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5766"
  sha256 arm:   "1aabea788b254218ec8f116c7c6bdd7b1cc5fddf09850daf2df391b68bbad2a5",
         intel: "218a06f8374bf699ad78c9146c7a541bb18a7ac824e60925d090060320967a5a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
