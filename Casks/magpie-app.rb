cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7842"
  sha256 arm:   "e22fb69352802594d5f46ba658b2c102b11eeac6a40dcf80571207d502871cda",
         intel: "7867c2c3a6eed19c5b58f5e490162d93792247f86bb43e96e6baa3b3d881b297"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
