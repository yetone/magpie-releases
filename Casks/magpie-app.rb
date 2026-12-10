cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6074"
  sha256 arm:   "eb9d1f4d2d41650ce4c6817cd7c6cca6fa240163049c2217ee11e067d3b9e1e7",
         intel: "309ceb32c2e90eecd457d7d1e5f0df298dc462fe5469811efae69cea2e02a436"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
