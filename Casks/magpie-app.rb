cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6698"
  sha256 arm:   "9e290ee01c8a1cf2542b38400b40ecff8d37489747fefe8c11b2094a0f0c073c",
         intel: "d3f3f78d0460774bee07bf2df585712c611fee70955323e83fd14fd977e57896"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
