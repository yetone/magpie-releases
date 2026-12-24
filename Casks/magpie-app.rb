cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7422"
  sha256 arm:   "4ea1e8290c13b150b9efe72f21451bb666cdfa5d3335aeb158c3fd121cd5c9c4",
         intel: "27b489fd7c7a1ac0d2ed6ca5c8a22a47e65484ce1e7a84abb1e6b64aaab8bc3f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
