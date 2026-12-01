cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5278"
  sha256 arm:   "0616f023d334eebc091041fede1d7a1802583735df7e8b2f047830c6320e21a3",
         intel: "719a7a0f28b69d92bf23244d3f69c22200e378aacbd7b2c37a0e202cf2d2bb46"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
