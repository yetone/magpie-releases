cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8279"
  sha256 arm:   "1b2d2910579fa78903c7a1a7eed38a271837df9bbf86c7e4ac8b2cf33ecebb69",
         intel: "29e74864bdedfe85364489a9fae23f3fca3224f25d837d31bf8474ee8316e968"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
