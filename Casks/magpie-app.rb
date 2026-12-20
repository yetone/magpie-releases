cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6848"
  sha256 arm:   "b9667a4d5a9245e6a7580a0842b6a5d720d55cd605d2c4d945515f6d75b22ffa",
         intel: "13051324a624641a1eec78c03588c9df328a68f9504fada4837ec5aef54feb95"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
