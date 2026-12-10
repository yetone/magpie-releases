cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6110"
  sha256 arm:   "f741eea31f38c3878a71ce5b2e1b75799659864a7f5113f973e8c3a1c56e2127",
         intel: "a6d1516bb0bcf6300444d67d9fc71d2464db2210ca584e997ee75ab03d1b1fde"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
