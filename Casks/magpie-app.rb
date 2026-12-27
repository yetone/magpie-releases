cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7847"
  sha256 arm:   "d6d8bd31b8a1785ae5b7006577ca01cb2f11f13084254d5eeee63021a1b63172",
         intel: "4145cdec7b7aa1a91bcd3e8d04fa3a311f532ce431c9910dd5a4f86e9b16908b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
