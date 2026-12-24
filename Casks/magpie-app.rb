cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7483"
  sha256 arm:   "537f91440f2dfff18c9ddd0efab4815805072b1ee0dfbd08947163841adf12a0",
         intel: "4abddb67dea9a2749155deadfbff6197a6c541d3844a0968eaf9e44ca71f0873"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
