cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5333"
  sha256 arm:   "36945d4dbbc325ba9123813a5c8a76fc6fbfd3f78e5d204e766858f7d494d868",
         intel: "95095b220f0542f4132ac344b6d4592780d8038f0dacd4d4954cd731e6285620"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
