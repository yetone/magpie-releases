cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7152"
  sha256 arm:   "4b9da79f87b22a9579857faac8c1df49e3064a99605bad132072a891d4910521",
         intel: "10f813231c908d3b94dcea3510483b8bafba4c77efec84d4ca7d8f5460e3a5e4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
