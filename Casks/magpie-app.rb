cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5500"
  sha256 arm:   "0a61599ae665388c0ddfe056a8f87a57c05503d6b9d996d7ef3036f9a6941720",
         intel: "1b496f1010d6ef6cda84db418ae963bb4cfb905307f8143471165462d7e1b893"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
