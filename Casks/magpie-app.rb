cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7984"
  sha256 arm:   "7a5e645b99e0aac09c973095fe2c013f092f17b943f43b4c39769d030455da43",
         intel: "2400152e181de852855ef757266e0367c9d070d4242a507fd5c04d483ef8208d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
