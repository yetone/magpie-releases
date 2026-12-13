cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6373"
  sha256 arm:   "7cb8d6822b855f8f2af181449010af974e9234cc967ee31e3ed47529d8b3f30d",
         intel: "ab30c0544971332a758e650559ed139403e525a91c1f8a1418b1686f7880f220"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
