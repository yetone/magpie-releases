cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5487"
  sha256 arm:   "3db0ba834efe4e03e26e9a926128c7cae67a02847042ac0695f1ed58bad690b6",
         intel: "0731ec9f0ca8add13f97ac79894256e8423adb58eeedbca32e845c31606d739b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
