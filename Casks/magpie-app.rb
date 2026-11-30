cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5206"
  sha256 arm:   "cabc97f02915341ececd08735fe5b37dc2a7a08c98f4db7188d9468edf778716",
         intel: "fc216f53c941a584a734fe6dcb700fcde5d45776c9555bdde657d609a29b632e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
