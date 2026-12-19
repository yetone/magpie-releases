cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6823"
  sha256 arm:   "44c5f94b471d02d8ba6c1c613b490059b8722fb787cc0db2473264adb99d5b7d",
         intel: "ea6d018a233b72e59f295e14c4d06b3bf5cbe86985716d05b594a8cd8493039b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
