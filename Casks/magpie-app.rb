cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5770"
  sha256 arm:   "c4081fc61a08b00fc9f72e0c2f2fb4db3d3c3942a8711b4a87cf25cd02cf783a",
         intel: "04c00a3583ebc3d4a227e5c5b8bc90fc653c5ca6ff7ec74827ffa5d6485d835b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
