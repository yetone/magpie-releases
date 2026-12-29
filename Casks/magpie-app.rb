cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7986"
  sha256 arm:   "fe3188eecd98410a32d4371e7578443a10d7ca227462bf849f3e05f28fa1a906",
         intel: "9661158147cdb72f41c0192c589b66eca7c64b943cf93eb3d7e39c9edb296a75"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
