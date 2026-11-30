cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5168"
  sha256 arm:   "9e53363f921b4dfcd58ede1cdfdcff76dc4b45f48c1fe324a400ced2bf6b639c",
         intel: "7ecb1670c8ed3e184d0d130b84964855ea68f1bfa9aabba8755786400195e30d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
