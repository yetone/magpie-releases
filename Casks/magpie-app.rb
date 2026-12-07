cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5865"
  sha256 arm:   "236827bd03d7c38aff1e5a29e98e9f9965e806b434e3cfb13cedb5e23c2e2ac7",
         intel: "5cd9d832bfbcde5bfec9bee1f5404ccb0b4c65bec1f5f56c68023d502214ba11"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
