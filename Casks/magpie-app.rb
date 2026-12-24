cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7312"
  sha256 arm:   "9e1621d3baf905e1a0abf52ef50499066a3269e6629de93fe3abe56757f31649",
         intel: "2fb6a8b11dc074115f3820cefa744005a8143a82e8c87c9f4167acd4ce73fc2e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
