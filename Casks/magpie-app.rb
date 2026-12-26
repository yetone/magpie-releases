cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7790"
  sha256 arm:   "08dfa93d4f12eca3013f5b06264c9594cfa2cf48269a6e20c7e60e2f0b59b41c",
         intel: "3f4c4496a4de5e1006a9d14083fcb4c1d54f1ace88d6d25fd11bf02b0ae77a4a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
