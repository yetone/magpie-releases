cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6468"
  sha256 arm:   "04ef516f9f1f07d030ad800aff0ebcf68e7fc7bb6108d7e76336661ef18f3f72",
         intel: "17e5c8dfe170fdc668e8fed7ee7bb35ca8854fbf973cc6315596af6ca5b2c716"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
