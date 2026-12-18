cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6663"
  sha256 arm:   "50fb96ec70314a6d13edf114433f5f894c71e889dfa9cab1c1cc5bf7aa0c01a8",
         intel: "aadd275e79387f32f3b3697b6c9b4194f3126cb7cc7d8d85794f7a3f102ce96c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
