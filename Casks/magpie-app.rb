cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6217"
  sha256 arm:   "bb5c839a4b99da78d3b22d179bf332b56debc5c0be4cd03e9b185d2e53923be7",
         intel: "9df6405c2e8b8f8c7ed7e5f1f34587afef046d338b77f0989b66e40d31b28f08"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
