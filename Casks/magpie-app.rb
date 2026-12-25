cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7646"
  sha256 arm:   "ccf1dabd1048d94ac3590cd4bdeb890544a386197c73ab49100b8ed785e3206c",
         intel: "e57e7f64c1d671971ec95611cd3c21d47f21ba3b7d43fa383c1cb997d6a4baba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
