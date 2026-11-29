cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5070"
  sha256 arm:   "7603542378c80e54fddc870b1cb3d3054d4ac85a5fb0d2de812b0226ab033b0d",
         intel: "7a8c6880825dc81891b4e92a84f4ba3501f2f7d56e538f7d152b30ce0a6d0fbd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
