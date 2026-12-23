cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7244"
  sha256 arm:   "31e95b654bd9493205307b2e0f3fa641d4772f3d56f7ac8e181e299cc100c846",
         intel: "55ea917758da7be319adcadb3d0c0aea0813de8dbdde9e3afb6251e6e36ec640"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
