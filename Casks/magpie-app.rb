cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7258"
  sha256 arm:   "19bb2aaf69d54641349f186557d7444674671ed5edb14dbd622dd76d744a4855",
         intel: "e8b166f08a18bde02201a233abeb13a70653fc112f74de3a9e9c64ecdd07f027"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
