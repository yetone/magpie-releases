cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7918"
  sha256 arm:   "fcd5a959f812f7ed1e140ea7d8555acec5b4bc360f6a87960bd2e8ac506ea2ce",
         intel: "4c29896f592ed99a48864204a50044f10f4dbb401ecab05b722a50da790fe48a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
