cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5438"
  sha256 arm:   "bb28a8c661ca605fc598e894c7b58a3a69f9305f043f03853fb9659d9051bea4",
         intel: "6aa9c9a2991737823f9a39a56fc2ffbc95772d6708d867a9a060a6d5af8496f7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
