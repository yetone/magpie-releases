cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7315"
  sha256 arm:   "c23aad776afeab76bda9af2a6c910fad6a81e802353332c7a9b16dee106d16a2",
         intel: "2d7a13657e391e4e7b51c815419aaabd9cabe14b9719b46d15042081d16406f1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
