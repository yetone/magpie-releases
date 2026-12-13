cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6414"
  sha256 arm:   "5a8dd0ba206c676262d90a90624fc1d185b961c55c7d21672ab5225f51c5887b",
         intel: "3453d38cf4cadd1a2900890a166a54576faee7fed4330c7c2a9ed419bad96dda"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
