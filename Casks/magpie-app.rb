cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6749"
  sha256 arm:   "07abed7de1ce31f607c50c78d20d698756fc88b54704f92dc738ec6de7488a0d",
         intel: "37d5d2dcddfef52741faf1ad0f17fd9046d852534461c9080ec6126d2675c0b5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
