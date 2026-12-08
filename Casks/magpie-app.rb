cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5944"
  sha256 arm:   "5606009cacd0f6f7a6edefa70f414a8c17b65319f4a35c55fbcaa870c87d3006",
         intel: "3abd62c4fd73da619e542bc23aca56561966f88d5aa449c30df427dffbfd1b39"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
