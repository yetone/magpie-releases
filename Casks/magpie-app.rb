cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5589"
  sha256 arm:   "85f70a0af20124029b9b083c8e1c9f86d9a4ab5e7c470bff8fb0b1f604c8f788",
         intel: "5500f893d8f5866c03a01915d35726e6b999fc5875763ef7582434f698aeb6ef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
