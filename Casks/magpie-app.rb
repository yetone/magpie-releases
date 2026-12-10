cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6104"
  sha256 arm:   "1147d4bdf21bcedf3a3632b3cd9a7571fbf92cd749a13395dac80110275c9ee6",
         intel: "61f76d71b2f492f209459906b8c4029c26361a197fd27238d7ac7b65a54ff0bd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
