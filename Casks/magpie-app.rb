cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7763"
  sha256 arm:   "6e228171e1ab214da4f6b239b0c133d5c94d6d11523a76eb1ef72ebe7f595351",
         intel: "03e4cdb61659e6f4749de2ea4f131a99453f755f59b4e7e7f1d12f2f8833eea4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
