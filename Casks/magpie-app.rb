cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7625"
  sha256 arm:   "dab6250e5b6945a4b071a7c2eab1c91161978dcecbd91aefa8562ca42f765fe3",
         intel: "50a04ef5b76ab3817024f40c6c6891f7b9e7f212710cf90cde7bf366d6b44a8e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
