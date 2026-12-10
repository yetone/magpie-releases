cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6093"
  sha256 arm:   "14e5e301d149b8a502b43c9a6d0d17e80ed677f7afcf55b03b08653f9df39c9f",
         intel: "a25ace376433fdac7df283e4c3c115edcee17ab0c81a1f2765f111636176011c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
