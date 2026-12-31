cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8131"
  sha256 arm:   "44ca4e2be3736caf16092b8702410a525c2414b440677a1e37ce0a12dbe9e0db",
         intel: "c04c586f1ba68cf96805cc87393dd7e99a96cd9248baf4d9d0e4c029851908c1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
