cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7674"
  sha256 arm:   "31cf3fbe790e4703bb93f3b10a0f2a73188e18ad8b4c9bdb3dc45fa6468ab3fa",
         intel: "998b9ba01e13132811d76f363bf37c44ea4fdfe24c04d2aa4d8028965b4001d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
