cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8112"
  sha256 arm:   "82913d5a86ee0d2bfbc6a8a2e5e499956dd53edb753070a11e2c26282ecd5e25",
         intel: "1ab270f13f98b9e9abb20906d88232455fae460788825661eccca379cc103857"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
