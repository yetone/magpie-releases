cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7228"
  sha256 arm:   "49f19f0e9c050661036a9e2ec42c60e15a0a44fca666536ba73b24198dc3e6db",
         intel: "53f25b4967a7a6fabbec6c815fa9d6dde906ed249a733744dcd5c54597bb4dfa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
