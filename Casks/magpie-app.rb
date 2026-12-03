cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5525"
  sha256 arm:   "c989c60c583fb982c3d532f0dec737f14515a89bd44f9333f6907f92c464e1a6",
         intel: "19b46786857e0b32a2b31478c28f499df606d072bed0ef00d498762f4633ecea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
