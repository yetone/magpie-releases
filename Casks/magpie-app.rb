cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7219"
  sha256 arm:   "580270bfba74daf51097e8befa6f7dcf9829edf41bb0a27539558af5ce3e4792",
         intel: "5945a4866ee3696e4d9c13b656a64da02c6c84f3ae371d0b4612e47cdae13f87"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
