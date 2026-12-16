cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6622"
  sha256 arm:   "0580e04282d7672d337365f2a19184d41255f1101ede6e3581ac9ab2a001ae22",
         intel: "905ce03d5226657f567c8b93077e19daa1fae2ef37a284ffd839de4a7e686867"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
