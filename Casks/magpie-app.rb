cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6943"
  sha256 arm:   "1cc76d5d73dc0e6e6162686684d00c79612b6958c80de3da6e5289cb43b96190",
         intel: "9bb1cb40ee18d7e6cc94cdc2a3db5835bf95cbe43b60bc9646b1f24a0d90951e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
