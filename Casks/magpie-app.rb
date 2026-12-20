cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6940"
  sha256 arm:   "50db20eed12f1e4d5d62bc0447e9cfd22a606413f9244aaeaa11db0a0bbd31d7",
         intel: "ff6c1d9cd94a9f56c8741d8a51f9812e444eb5fa08aed3da8013bca216068591"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
