cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6211"
  sha256 arm:   "ce2e1c79f120866e74f2d47675a2bb557ba2d86d253b9c7fbabbdadbd57a1857",
         intel: "74d2c9a5a0ce60b7ff599e0e55fe890d5be607edcc899c146149b426ab22b233"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
