cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5911"
  sha256 arm:   "a01a14f274b6cd6537650062c1b3b7a0c6ea8422e753aa058643cb8c7c856d6b",
         intel: "2bad5c7b06602fcf765f3283c8db2ad33433d60eb722da61a39660646354e204"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
