cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5262"
  sha256 arm:   "a66045d96231b5db1f048733c1862118cec7fdc50a04c2a61d44dcf9e0fad651",
         intel: "6ea38c22f215a27589e2a2034a25a7e5d27c790d85957e0fa57e3080553e0b99"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
