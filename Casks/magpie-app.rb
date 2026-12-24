cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7318"
  sha256 arm:   "65ce32e4a38e7ad9a7b7e34dd7e994fa636702fcf9076b0feed37957ca218e0d",
         intel: "297ec4b09ae2a2b53566f7bbcc4a9c0a437cc7430c56f0869393449e9c7fb193"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
