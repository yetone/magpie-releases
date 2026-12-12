cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6276"
  sha256 arm:   "53b25b7affa17835399c7c5c6f7a5ea641b2a2533900a8c656aae9a1db368460",
         intel: "0158e4c7059b6a06c0940f0e8f22cdb9b8ac51faa6f0e9ed5a26a2d39ea3b733"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
