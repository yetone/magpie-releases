cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7308"
  sha256 arm:   "bac422e38286b7d3aba166657ce0dce9ec451f3a917854b23666d0e66b1d5081",
         intel: "bba4c1e1c8dbf69df07d5cc3c562b71cde8f86bf141c3f21666f46f4d7b2f48d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
