cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5150"
  sha256 arm:   "306422fa1f7d87c211f2af8d29f45708d6741f24f17367256078b83543d10321",
         intel: "8d7eccdc68c895bf6fbc2a96a70eb9e819ed8f5829ca6d0443e18aac346756aa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
