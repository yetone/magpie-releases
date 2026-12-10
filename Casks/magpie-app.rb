cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6116"
  sha256 arm:   "90ee5d7295b8f6edf4e4a651984b6b3418074064cb46dd1afcf64d8010e12f4e",
         intel: "de440785de0baae2185442c9535a6d31a91a8e58cadb0b9b9fce1e83dcc8ea1d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
