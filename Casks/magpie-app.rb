cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7523"
  sha256 arm:   "14d26cd6e90fc75ae7ca2a4b9c936f12a54f50d39b3149522f8e0ab12e74a451",
         intel: "2122b2a59d71da6249874f9157381867418ea37b317e8772055a8a4185000f7f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
