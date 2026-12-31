cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8114"
  sha256 arm:   "051bacc50cec4734a996c42dc8440abc6fdcca7dba1f67ee73a8b6409be35f54",
         intel: "ee1644af1e190add70439fe629fba54eac9624e76ceadfc3d60a49d6d536569d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
