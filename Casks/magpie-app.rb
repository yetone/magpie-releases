cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6592"
  sha256 arm:   "d3ea00bd3a12d591560958bb0a1ecb936ee507a2a23b794895401bf48ac6bc95",
         intel: "20e2c6c192709ca942bf73cd9b09b5a149c190a86a9bc9a9d0dc3cb1a53e182a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
