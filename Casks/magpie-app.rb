cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7191"
  sha256 arm:   "8ae8c5772c3d5fcd7d053da7d07736cd13c04b948cc64175a3bf9b6ed2d1c97a",
         intel: "77e95421eea7b7a6ddad2c662d0df4f4ef81bc8080b7915781f2acdd65f03335"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
