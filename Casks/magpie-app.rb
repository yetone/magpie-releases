cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8013"
  sha256 arm:   "18a0fe63778084147e13db5838ceb646c70e25bd96aa78423cc4a2d8763ab91b",
         intel: "2acc896603514d5e9fe54ce7d071d1c420544f3294840c055f7ca93b8c4300d6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
