cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6120"
  sha256 arm:   "0292fdfa5e9c9e6227af62294433bca8d63a09df7211de94ca5ee32aa51c6dd0",
         intel: "3e527bef5f43e03d409c264bd3c05de814c9206e55790c3279d46a10a3492f87"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
