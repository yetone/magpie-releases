cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5618"
  sha256 arm:   "cfa5e090a8f063ef1f81199cf6d24ebab6e31f47d5f14a0fafa25f6daeab2679",
         intel: "024ca48565b4eb8c9d75ce3d64fd9b2d4d0f523d9b9b013841fd8b0d01dc6443"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
