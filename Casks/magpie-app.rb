cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8201"
  sha256 arm:   "873fc7fa9bbf08664177ec9027d83a85b9053027f18e5ca4f83dfa3e0d6cdc40",
         intel: "bd94f60836d181f46c837c9ed88b2c09690ec7c9a8297d74b91ba598b10b5a1f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
