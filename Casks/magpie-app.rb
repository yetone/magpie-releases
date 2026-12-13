cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6359"
  sha256 arm:   "e7c83d35336593d1536007c1f763641b4c094314b35599f70baddcf462849ac7",
         intel: "3e9094e3d53286c0e486faf243a7d85a93fa7e3ad1a4b5ba879ecf6ce9a90077"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
