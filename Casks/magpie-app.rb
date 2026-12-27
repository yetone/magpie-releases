cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7840"
  sha256 arm:   "1348bccf5ccaa9b33adbd0e14f1af82988a12d8077cfc467aad7907171c8d2dd",
         intel: "1874a838514b65474bbe359e03ae23e19b737770b2e85c717d0fdee138ce071d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
