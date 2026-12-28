cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7895"
  sha256 arm:   "c0d2569c9169c837665c7c9bf0e2640dfa0f3a81f2bd8edf7e78ec761c6ce57d",
         intel: "29f504258a68b3a2bec8d1a0c0d0ed7a424ad76fa2d9925c4c261d1e81c32b2e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
