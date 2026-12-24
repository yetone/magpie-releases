cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7444"
  sha256 arm:   "c7d1049b4c892fc02c3474b2e5b2c966872e83d90f117f9086cde5099ead70a3",
         intel: "60b11f17d81ef473438c8bb3c4e1b9895ac570ae847cd6fb1a1adfc4646c58f3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
