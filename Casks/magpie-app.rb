cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5984"
  sha256 arm:   "0f6213ea0778db080d116942dd9d5cc895494bd9f1a66bc58074b257c439dab9",
         intel: "7c425d00f89e1dc4121b9a82c31d8c9ff4558746c8feb79b6a3b39fe94accde7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
