cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6452"
  sha256 arm:   "2370f86e99c2027241a8d1a7af90820a3a7adabb003ddee0cc4080dc5ee2fa6a",
         intel: "8d427ebebbfb117c47f703061091c6735e5cd63fe728b812d94d0cf0ac46f799"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
