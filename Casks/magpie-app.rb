cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8238"
  sha256 arm:   "3172bcf43fb866b0f40f4e4eeb365bcc984435ee0ba6e9e80f4553d1f1e4eac5",
         intel: "4620365d3c68d238faa7a81dacca19f5a41e353e256091c45964db167d8fb4c2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
