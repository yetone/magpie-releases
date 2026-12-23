cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7271"
  sha256 arm:   "f3bb6cf711af763eaf90cdec1b85e0ff5b77c5c6e4b12adb1c768bfcaa066672",
         intel: "7395c6d50ed27facff277013f1df9b4782a0346c145cedcce064a29895357e33"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
