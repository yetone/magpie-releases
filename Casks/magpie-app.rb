cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6066"
  sha256 arm:   "2d751c87b4293c601aece4f3895b24db11e7b6ca86f22ac6bdd033e244fd9084",
         intel: "398d381b943d5976ef62719c36c6fbdc8e4f358791912529444a21dfd4d9f03e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
