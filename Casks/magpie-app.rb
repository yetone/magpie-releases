cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7929"
  sha256 arm:   "906a8ea3036e8352bad20dc18062637ede0f3b200be9f41d42ef7d4dfa6b23d5",
         intel: "73c7e5808dacbfbb83af9eb7a7df428c40015d682928ebf90cd330f5bbd8441c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
