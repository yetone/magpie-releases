cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7242"
  sha256 arm:   "11cdc797a5173ce5d8c5f558542ca685f18ea54841f0bcd19ca843479f4efa9b",
         intel: "2456da021499c6761b3bf2099018140081c01d35275ce79868af1f35a4a3555e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
