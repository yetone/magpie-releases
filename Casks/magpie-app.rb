cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6378"
  sha256 arm:   "08265cfacd87c40a4f6719b9e9527dd34e16cf462b75bc716cc21c16303cee3d",
         intel: "b595cfbd9c14e7da4ae9876fd15cc896888522a7611da131811d305f878794d4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
