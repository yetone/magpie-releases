cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8154"
  sha256 arm:   "ffc77c031a6bebc1c7d5744cf819214d05e450c63e527b2ceca43a981dc8e666",
         intel: "88ce1d093533d79780ce47e1f26f396d78ab2a43b8e6a576c40defaf089108f2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
