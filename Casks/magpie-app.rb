cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5145"
  sha256 arm:   "590d2ddd3f3936334327a14a8a380248c09292e6a5d27d38b2f74ef132c72582",
         intel: "84a78665943317dbb0aac5b0e6956fd0b03828c8dbb148973ba3c7c674be0a35"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
