cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7743"
  sha256 arm:   "69cefab61404e4f86d30c620f944333b6c4f7392158f01fd397bb63f2fa0c3b2",
         intel: "4659cb64b0a03799ba4a3878dfe3de03a7fcc5dc22a7cb042d16af69bbbe0c2d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
