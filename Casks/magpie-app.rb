cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5203"
  sha256 arm:   "c37c94663222ab5e506d55974e74d125cbd13793ab11e6b2de8d1baff5ccde3e",
         intel: "e7eb840d8f203b6454980e165b4d25c776cfc1510a2cb1f2fa9cb1168e3512d1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
