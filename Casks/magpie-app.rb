cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8010"
  sha256 arm:   "6a97ad3ccabb13e4b6e7c6b5c0cba198eb9d1f6af692e84c6652f95e1d558227",
         intel: "01eca353ad09118da215f5ca2e6332281d090edb2c7dd21ac7dd5d8906a569cc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
