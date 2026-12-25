cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7652"
  sha256 arm:   "143cc192e6c6cd9fe4c9f7e0d059e286a637caa4e9e8bb8a471b7b93cfc8cd33",
         intel: "c152e90a74fa4adc0bac21a470057c6209dabd6c0893da5b59569bd6482a9e3b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
