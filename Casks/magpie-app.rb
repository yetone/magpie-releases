cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5131"
  sha256 arm:   "01f6ff32bd67ab324a76239723a95f7542325e4b88afd9807dc102a16968674e",
         intel: "2d3bee8ee9e0f6b41dcb4c14e1a18e4def14a87aa982cdfc12fdf85f7e1f4d04"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
