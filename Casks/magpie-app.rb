cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7871"
  sha256 arm:   "2ff51edb607d1f2c434b66f98e093bc47d12f22a336ba68fc075576d5c95ae96",
         intel: "53e1d833907a79c0f766e37cb04e0bd815ea9a4629a1f3a2eeb9f37c5c2935dd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
