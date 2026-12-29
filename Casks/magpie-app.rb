cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7954"
  sha256 arm:   "d1e7465f5eee94c065e70f9a4813175a02142b3f86b883002dd251218d9ffb88",
         intel: "1ae21174cc0d0fdda5918192af2d5158d231783f400ebaecda4d9ef84d9ebded"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
