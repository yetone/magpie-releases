cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5934"
  sha256 arm:   "eb29f300d3a203655c41f618cc663651b6117fdb6048618ad29594081b2e8480",
         intel: "52ccd69225191dc8e35f07da528c7b7fdf6bd1654f90c620d5d37d598aeaf0e5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
