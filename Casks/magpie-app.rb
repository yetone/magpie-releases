cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6582"
  sha256 arm:   "899c623892a7cd1a6a2ca046c23b833b93e3f0f6e05cc49a6f7c94a468d91d96",
         intel: "a16435250a6f57876bec460973d7027b034267af658ca0988e3a91afaedebb3f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
