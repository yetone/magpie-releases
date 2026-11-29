cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5123"
  sha256 arm:   "30cf28df1e944d2927ec95a66ab60d27a84a7aa08a165556a0c51420004ba5c2",
         intel: "53e1a47b11b47a1e182b33027adb7e1c1993a2eed392a3843ad9c34736157e60"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
