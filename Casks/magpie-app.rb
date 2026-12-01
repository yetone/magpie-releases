cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5320"
  sha256 arm:   "40af05bf1fd5ef910d8c0451deeeaa91ccfa0e87b5e9d2a70778e0b223409096",
         intel: "165bdb841bd18a03378f00d75e19c706748a37f5a4f43f5f001f859dd830fbb6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
