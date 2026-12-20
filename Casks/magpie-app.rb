cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6965"
  sha256 arm:   "67803816da5359e886541feb6fd95c87dcf461bed185710c36e65253c3b3ee46",
         intel: "48a37b75fad5ebfbf52424b29dc5a318fb5af70c562df7ba62ac0a4eb21479ea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
