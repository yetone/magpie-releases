cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5376"
  sha256 arm:   "9145e9bc30ca9d18babb64fa2e3ab84cb740b73c7083cab07b8d84fc1549155d",
         intel: "461815bfe0b378c3a9ff9a647d72aeeddefe4f4419b1be161353c9165148621e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
