cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7905"
  sha256 arm:   "ed9aec258065ec006b4a1382d3f233c6ed2fe625f6a111e1e5de174773902e83",
         intel: "cfb188f86679998ff4bb6ff60374a7750634f95dfc3034f5cf49fe8b9954fd12"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
