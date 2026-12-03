cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5545"
  sha256 arm:   "dbc23c54843f5990524c975458fbf89e091b0a34c7e68d9ea4fa955e046f0cc5",
         intel: "bfaaa24b1ba9859316fc0011b27b19603d36e9a741093368b86e79335e35fa5a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
