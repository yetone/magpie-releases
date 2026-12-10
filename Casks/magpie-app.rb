cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6111"
  sha256 arm:   "c6fc162320af76d3a7021480e963f0e26b14debf8612e0ad05c009486a1e986f",
         intel: "6c1c8ea71323c01fc012a91ce70a5ee5ff79f2a198892f8d1dc4f9eae34a046d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
