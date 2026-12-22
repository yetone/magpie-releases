cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7115"
  sha256 arm:   "ad2913aa1ffc69a116fcfd2726778547bc0ca64648e9fa6c400e6a6c70c4f635",
         intel: "8e0fe4e40871b3ee3e6bcdad5a20842761d33980d831d751e6c43835b8807602"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
