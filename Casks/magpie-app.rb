cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6028"
  sha256 arm:   "9ce67eeff132ee3fded5f8f91e5ed62ab01809c52d49d16c7c5c0ae52e1bba90",
         intel: "bc832e3b03b5effc94381f28d6d2b21a4904eef7eeee2e5dea92f698e467a6b8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
