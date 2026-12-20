cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6890"
  sha256 arm:   "b22dfe2dbaa9fbf72b3c54a5394dc57011936f41c4aad67836022b8140109742",
         intel: "b00fc930ba08398df1d5954bd3a98246427a44d14319a7e2f9aef0b3c8aa55cd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
