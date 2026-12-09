cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6004"
  sha256 arm:   "4a5a961a4c4fa6d5d9ad2fb6a04724c61f7019cab65b9c093c23dda0d219dc75",
         intel: "5c63c101c89b60bb58a281ebb2827a45fcf225a1847e91ba7336bd7123e6aa4d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
