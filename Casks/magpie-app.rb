cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7533"
  sha256 arm:   "602d35ee7f3d9433c57b6ade3e5a14a5b24e002161a40ae4a4eb3e388baff408",
         intel: "0b9a21eed98e0683c6d9ef1b368d1ea9896f0f8556aa649db17c91a23e6b76ff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
