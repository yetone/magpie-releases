cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7559"
  sha256 arm:   "b348e0819679d62a621965b5f3c42c1eb554c5770f48c7a5389ecb1a70831dcc",
         intel: "464e0bcba4de5cdabf9851b1d7678446b6fd416225aceeef56ae358eb3e5333b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
