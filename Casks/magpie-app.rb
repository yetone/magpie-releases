cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6429"
  sha256 arm:   "34fe04c770a2aaff023a4b506e0d937ed0eae509d20b38086997d11f9b77d43c",
         intel: "5d3c5a15d56894d78f1531b4859b65f635795e645b551b342dc05e4ac019a91c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
