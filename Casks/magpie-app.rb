cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6812"
  sha256 arm:   "f0d0bc3c85658df21e63c5673be1d259a811a96a10016afdf4a1643208d741a5",
         intel: "f36d80b62b79a113b0ec276fc08760ae9c271cc9830888e7acdb41b4acef28fe"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
