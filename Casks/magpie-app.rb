cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7355"
  sha256 arm:   "44452ec46c093874558e83bcff53b5bef5cfa5243ea09d200286e824c02593e6",
         intel: "830ec18c39d30f38a4c9e9aeeb09ac8c0b2b293013c8fc0187e76a9dbc79d351"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
