cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6533"
  sha256 arm:   "867af328ff7bc7604d54462e207179bcbc533bfa25ab4322d11a1389147c41d7",
         intel: "4b2f352dc06ef2a7ebe17b7edde3566fc164a21da31166afc062638ca16205b1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
