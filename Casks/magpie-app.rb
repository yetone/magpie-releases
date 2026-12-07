cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5883"
  sha256 arm:   "ba9ca3937cab24ec313cd9edc8289f39f82b0d1af3a47ccbf022f2e9ae7a533f",
         intel: "9a9f1f71dc25f7cb39a396f50eb26ce65107c463c3cc41a47ad4c9e5cfbc317d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
