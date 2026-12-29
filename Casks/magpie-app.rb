cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7993"
  sha256 arm:   "46ff97f6904ffa8c38711329a3935d31e6e4cf2f935e84023739476321904a04",
         intel: "b89a366fdec1ff731b2fa17d617cb3acaa55f4c76aa24c1bc078a0730f5e8a1d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
