cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5393"
  sha256 arm:   "9bfe67fecf7ca3ce8883285866da67c5501123244a2eff2f204d57e7604caed8",
         intel: "aafb380cc6fdd9ec881adf0f88965adffd04374ca8df078cafb0de41441fc0c8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
