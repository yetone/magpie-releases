cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8088"
  sha256 arm:   "f7bfbdccf2b5942f8bad99a0b5de2f74cafa9613ab55e8daa5d7360f8c4bb0e2",
         intel: "216838aa78cc8a575be453019129d79276404d9af722720ddf8e12c6c6fdeaa4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
