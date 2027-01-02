cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8270"
  sha256 arm:   "56daeaada7d4497e6e3488e3618465921cf4e85c35b62b0d81c5757fa06edc3d",
         intel: "3220622480b196e97db0577d44e3b3f96f6001470b126c80b17925e8a5a4d68a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
