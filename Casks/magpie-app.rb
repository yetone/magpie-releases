cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7159"
  sha256 arm:   "a06c82333315d7e4104c505e20551775e4ce18507bd1c42621661d0339c6e8b2",
         intel: "5779b5eaab2864786aab35e758131c2859d583ee0f4df0cf64e8faca0347b2ed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
