cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7837"
  sha256 arm:   "3a3cbb1af406b4e343c545829c6d721a8962dedbd231f0db80a35961b39de359",
         intel: "8373a8a505cfa5392090434621351d4ef5a5f4803fe171c2e84f1f111635f679"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
