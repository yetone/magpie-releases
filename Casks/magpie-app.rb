cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6011"
  sha256 arm:   "5a3cfc981eb04e058dc24a7a91ee0bfec00fb0cac35561698e850fb282c75942",
         intel: "465a204c383c0ea00ea0950b6d7b7d046cafb7209dfc82c8354276474c8428fd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
