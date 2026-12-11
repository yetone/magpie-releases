cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6268"
  sha256 arm:   "e29ca0a55922498fca758c8531534ec8152370c348ef6551a8be96a4350011aa",
         intel: "e38bee3f67ce5530339361f888b57bdbb16bbcf60fe02169e7e16a992a6e3290"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
