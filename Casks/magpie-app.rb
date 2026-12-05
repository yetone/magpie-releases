cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5772"
  sha256 arm:   "213768d901791096a21b7156c86aca22271614873a6d74493f450269b4333bd2",
         intel: "758128f154f79405c4d8979922688c1ae15f384f1bbd7d29b9c54453a8d3a843"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
