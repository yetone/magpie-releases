cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7624"
  sha256 arm:   "5a1b06f534a3199b451c826ddae7f732ff2af572e110cea48f34cb45522c17d8",
         intel: "ec0f6844e5a952e21e219fb6bd2b0ca5d0bbbf858baceb544631718b52f936ea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
