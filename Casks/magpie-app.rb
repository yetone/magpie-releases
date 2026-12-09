cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5995"
  sha256 arm:   "2a21e170ee657c5cca69dc9f560301991d5438526cc057e6774672485a65d3fe",
         intel: "9802ae9ebae9ba14ee60653be1a13b216f968318e22970677f45b0d5c2c980c1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
