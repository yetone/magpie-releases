cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7220"
  sha256 arm:   "8aab5d9dc3b732ff094246ae52a8caf1415a27525cbe52e126fa2d32344d9872",
         intel: "087666a4a00351e9afe051563bfefa84f94ca56a52ab0049d7d4c90326b82c76"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
