cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6521"
  sha256 arm:   "b018269197b84199a0979d750fe30e372336c284e45bf0000c9fd4a207c811e2",
         intel: "a336cd5b64f7dd4d8c3526b9d5a7b106a2075a3dc9ce5e2e7d181cb06de02059"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
