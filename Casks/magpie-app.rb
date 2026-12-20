cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6866"
  sha256 arm:   "4105f89fdb64a337645e0bca72bf5381d7e8fb0fae5cc80f3c8f047c5d894bad",
         intel: "aef111ff506ab373605fc3e76fe6a345f88d2ba68326831d854c16f7cdb337ff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
