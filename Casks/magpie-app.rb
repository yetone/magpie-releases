cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6747"
  sha256 arm:   "254312a244f3565aa17673f08d0f86d65474dc9d7888a3329eb5bc7dd45fe407",
         intel: "862a74b1a294c0fa347f7b6e252d2f27cb800715eb726b7970e0825058597359"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
