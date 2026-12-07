cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5903"
  sha256 arm:   "70525422d2d5f3187fbd227c7a9a4fc87f03dbf3a8c4797b71bda22e9783a0c4",
         intel: "77b180805a3ef5076b8203d50197faddabe2ca7520bb7aada18a3c0d36aefc9d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
