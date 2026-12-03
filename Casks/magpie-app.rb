cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5486"
  sha256 arm:   "55a761a74e568111cf4760cba9b4841202635c71b550e5e229288a9adc5c86ba",
         intel: "87a2e23348cb67c497c2db26f5505f855124c964252c9cbf813d414aed944817"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
