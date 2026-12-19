cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6782"
  sha256 arm:   "0fc6a70e09d1710dfe6e2464cfdfed4952aeb754d5c4edb699b1c3e5a55a3004",
         intel: "886275b5d70b482894059e2e0e2b2e7baaadb647b4418668a584342dd798ed88"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
