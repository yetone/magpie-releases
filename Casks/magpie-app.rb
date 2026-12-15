cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6502"
  sha256 arm:   "3b5f3882403f98ab85507989aab0dddaa3bbd0319de7d1b5cddff9a41306b8cf",
         intel: "4b3e45bb79d456d7012e20dd51b9518f6227c5284d520c7f8385422b8a5c8259"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
