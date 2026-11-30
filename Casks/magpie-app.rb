cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5230"
  sha256 arm:   "c786287ad0d0a01c9c4aa1e0b02e4a4be351cafd68cf3fc9d808571a0ce09d3e",
         intel: "04560abdf66419209e7875d67849f168667ae5d97a41e35c21b2072101615154"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
