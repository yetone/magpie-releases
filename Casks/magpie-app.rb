cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7288"
  sha256 arm:   "13168460b6bf354bedcea45518591bc903bc88ec97b9034faf66402c5148b0a3",
         intel: "854bf3566c614863fd30a7f65c491c1f2d686bc3d6b8c36030782bffe9763dd1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
