cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5737"
  sha256 arm:   "6cfeaf7f17f5d35f6901a00ffcec260e7a4944786fce7c3b90d7ff514ce13747",
         intel: "d1ee16663bfb77373fdfd08a107b1dea1f6d9421407fe33a2d8febc930cf0464"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
