cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5113"
  sha256 arm:   "3b0f7cef7f37a89f1af6e16c938d31136932ad31ed112112e2c20bebcaa84a2c",
         intel: "7294e73f8aacd27dc3eefc16dca8cf56cb12de015ac3b15a51e2a364ae573626"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
