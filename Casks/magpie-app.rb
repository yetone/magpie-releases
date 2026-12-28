cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7924"
  sha256 arm:   "7a6868bac704ea48a77fbda1eda06ccac5349cfbd5541a66e1b72a70cdd311f7",
         intel: "06362a8c8efe28c5d1f17cb1cb110a24b8b0f7362f01107f345033d573c660bc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
