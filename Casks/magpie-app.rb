cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6166"
  sha256 arm:   "6384f46363b751290806497602c3a27052dba55c958a31505cb085535ef847c9",
         intel: "8457d780dfc21c4487a54348874bbcaaaba028186ea402289ac4d4dcb02dbb88"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
