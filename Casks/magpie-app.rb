cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6202"
  sha256 arm:   "9a87c93d7a9ea0b2f6e9fbb2070e985e6e4a56035ea51c274dd63fb6faea3de1",
         intel: "c6d9c35a9efb4944bc799fd937f911965119d37c79005120dc58aa4bd6ea6b08"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
