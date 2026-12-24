cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7407"
  sha256 arm:   "a03550f5ea4ee133ac92dd7c0854297c00c5fc6d2bac00c1b8f4765eb8fbc5f1",
         intel: "399effe5beeb34954542b43457a9bb531e9169f7e685067278a4599e7e7556fc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
