cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7916"
  sha256 arm:   "588f0cbdbce66250e30018e204edb50727254aa428fb2d277a0afbc41db52ad2",
         intel: "ed1b11a22931dcf0141f57f8b76fc8adb1ee5e201f536635db70f697f863959d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
