cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6367"
  sha256 arm:   "e4de83320cbb87135c896680a7d1e0131dee9133545b27ce62f11911f5d1f282",
         intel: "cd10a3ab6d406abf29fd7b3b5104211ba3de69be04366341fc41116b2c10fe59"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
