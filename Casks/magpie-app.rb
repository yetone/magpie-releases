cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8277"
  sha256 arm:   "7be255760e7c9264d3fcd4b8ae39c3bada45e8c535d062306b41a0e97ff67dcc",
         intel: "fe49e80489855f97a95fbb42db45ee182dd6898b7a98eb84251e9da98edbbacc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
