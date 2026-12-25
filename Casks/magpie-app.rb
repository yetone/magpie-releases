cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7592"
  sha256 arm:   "de32faca809aa35cdfe51c00173300f3c269821bb43d8f8dc5dd9f25c1ebdc04",
         intel: "c3f1633092483c21861f6d3b80b346e7d04712ca58c4ec2023577ae8f505ec0d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
