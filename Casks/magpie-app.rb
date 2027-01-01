cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8203"
  sha256 arm:   "64f62ebdd10f07c4c4c4f18790f564b102e9cdc6cdf59f2dbba9283f5f531d1b",
         intel: "0f317e233ad689f22ba0ea7e6b90b8fdfe3f1a0d402c8ec644f660d000d6d38d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
