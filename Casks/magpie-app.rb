cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6229"
  sha256 arm:   "291a1eaf12e16427d276e08d33e7ad18fd390f24d658dd283303001ed618db2f",
         intel: "2d627364dd9491d13d2151416442f6fb071606b004dbc8c809bbba568a2620cf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
