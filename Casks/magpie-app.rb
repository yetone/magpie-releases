cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7751"
  sha256 arm:   "b7254571bb53237a2aa8cd71a76ca9e6d8307101eb69fcd4583164ef3e9af819",
         intel: "cd1e2b4f46ef89814e537f4221b6e6cbee1cf07aa1975b45a082cfffb17fbb6a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
