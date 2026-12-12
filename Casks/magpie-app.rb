cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6306"
  sha256 arm:   "4e8138abf42ba73f9cd26244b820f0d67eb19b01037bcf3a7a0c395d910c2f57",
         intel: "68bcd1f6a8e2468095a3e147b0b004768e9a44394355bff2ac6010c752baa951"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
