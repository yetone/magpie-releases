cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6987"
  sha256 arm:   "4f9b6057052ce7d7706da55fd7efa601ca15ad85b19bc8c54fd362738d5d34aa",
         intel: "22543e9b85557ab4037bf3bc962dc85df288905e565cd1b08cca570a53583c6b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
