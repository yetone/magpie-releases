cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7727"
  sha256 arm:   "5417c376bed0c20096ede9a96e9e5030cb358cd292dcdad1dcaf9a9c9d4675ed",
         intel: "50cfde95f58596001c4196dda05c485fe93beb4a766ec71e4a6cb461a9f54e77"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
