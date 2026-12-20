cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6880"
  sha256 arm:   "9609518c1afd35a795b59613a6994f728db2d5f7edb58e734ed0fa81c3f250e8",
         intel: "9b7e2a88a8ad7b217a711f102b21c07bdc33e69aecdc33f54fe77747fb0f3a79"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
