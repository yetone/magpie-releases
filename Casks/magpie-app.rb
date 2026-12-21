cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7012"
  sha256 arm:   "34c87f90873e86c638a8a091ea847d80e4201466d21e6c9ee9c4978a239f3eca",
         intel: "53878d794246f5db8a05a0420265b66141738e73bfee26186d26161e5aa4e978"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
