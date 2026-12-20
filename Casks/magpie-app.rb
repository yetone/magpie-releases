cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6979"
  sha256 arm:   "0a628e019c4c5b410dd4713b92c25b7dcf3e2886fa2d03688b76fbd539f12eea",
         intel: "bfe8c4b19b7dbbef0a3b25e7994d98e55eaa3c1690a02fcb234f3333dd23b9c6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
