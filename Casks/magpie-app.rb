cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6540"
  sha256 arm:   "bdbdbb035564cfa2d4ab4ef6a98f0446289b7acc4b8f0460ddcb559881f29ad1",
         intel: "d2f3fb7db0d891b4e77e7e0b0413527ad87318839f2b426db18c7b8ae02881dc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
