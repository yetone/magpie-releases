cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6876"
  sha256 arm:   "3908419dbce1e5ca4169bac05004ba2516bc46b914beaf37e3841c408707b1c7",
         intel: "dc8ffd20343b5e6a5989a3310d4ff6eb75570943f47604d263afc5595c0920ba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
