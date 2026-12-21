cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7042"
  sha256 arm:   "6ed990719941b36b375c29b102d6c060e2a6aa34974d3f190eeb5acc1753d2c5",
         intel: "7bd0bc185be867f2a3661c68c1733840a21a91aad2ea379ffad0af34cc7cae1f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
