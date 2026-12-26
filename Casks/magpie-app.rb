cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7774"
  sha256 arm:   "d37a1136a72f22184c861343dcdc684200799c292d7a230a84e0a1b89878bb7a",
         intel: "08ec84c01d216cc53a8f6f90be9758fd957351980481c5132d1da55e8b218027"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
