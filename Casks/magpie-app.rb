cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5140"
  sha256 arm:   "ae9b8cd65be4226473f3046c90de261e7f98bd3377e64ea1728b38d7628d0f82",
         intel: "109fe62247713594035e81c78c30c6138c2de22801f0af46b254697e627e1216"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
