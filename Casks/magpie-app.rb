cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6027"
  sha256 arm:   "bf5cc11a8d851fdf9410525deffe9fd3a782ba44c3ed26e1a562b26bc17c9e35",
         intel: "22f206ad7895b2d484a39b99ffa31d434ed4902d06353ef13922d605d66e95d6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
