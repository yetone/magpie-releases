cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6691"
  sha256 arm:   "58fc40425ae131f34a7240648c7e97f6635e34c7e6613c8ed5718749b063767e",
         intel: "b0bdcc13a9b3ae4aeac482513457c741a04eecfc3d2a43e33b97a8a455f3d6e4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
