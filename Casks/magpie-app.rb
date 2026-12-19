cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6836"
  sha256 arm:   "0552163db4773ce6b02caedf786c55ebd2294414ba28f012687b97868a5d2ee7",
         intel: "f1449d9fe37fba9d89060af89a5dc6c04072eb8036c635ba59dc67097ef8ae57"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
