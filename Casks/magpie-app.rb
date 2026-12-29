cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7999"
  sha256 arm:   "428c5363e92d1bce8a4a7ca3811d9a5176ce4bbe5f9ed7bcb82d9375a9b9aec3",
         intel: "18633aa2ff0127a6d98013637b65692eca9eed1adefbd156c52953b7fc791592"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
