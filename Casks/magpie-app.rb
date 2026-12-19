cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6792"
  sha256 arm:   "eb988901c37eff43d69b78264ec8c71b5b2256dc3a696ac5b8f1d508a60a9221",
         intel: "36169392c1fd789ce7cf5eacc8910dd69bfad890d3f62e73acbbde9b53ff0ea4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
