cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5677"
  sha256 arm:   "23cfb06f926f7a810049cc4cd584eea56305408f94df013847f26956de4e2863",
         intel: "f75852334e76f98904ba2d43e106385033827c63c749b9fbc4c49d7eece41e76"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
