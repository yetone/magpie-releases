cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5709"
  sha256 arm:   "8bc1fda13bd18b8a2dda882f942137c383b00fa0f5d04d0dc2294690f113f9ab",
         intel: "06f71be7acae73305ef96a0b936c62628a8c9bcdf9de234d96af73c6dabadb8a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
