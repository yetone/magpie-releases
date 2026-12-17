cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6647"
  sha256 arm:   "aacbad1b81aeeda3527bf6fb316e839428d0b2f4e0d82c2483711ae191f387cf",
         intel: "d3f55edfc3a9994d575d8d66d46cf4138ef348a893c3ef8c9f552070d2c302c9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
