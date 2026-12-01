cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5239"
  sha256 arm:   "e8a71bcc67df65d1727dc02e6f58c5aeb405478468876cd79145f087eb4f7391",
         intel: "2de1f50e0634f5288ebf426508356a1e429ab2694f64ace70c50d523a516603d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
