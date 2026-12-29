cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7963"
  sha256 arm:   "035f3667cccd332018a3bfd6227227b201a3cca70e2dcd1bd1605c3bf8fed08e",
         intel: "9bcda58d8734e75a50b31e0aee0b1637446463d6db99cbcc5066bd214bd27026"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
