cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7761"
  sha256 arm:   "acc70b16770df4945bd20590de4010cc1558d9bf4a140bc17dec8535873e02f4",
         intel: "3d01456f7a696c8200dc3dbe65b39d5110547c9056d1264b33b86a55c19d323a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
