cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5454"
  sha256 arm:   "2ad774e00667128f129586d911496c95ebfe2ccd6cf1bca7d72ccec15838119d",
         intel: "0fa08d7ac8885335f101b1c67f6ba360d216c8ed600c6f71d4b5fa697ee7a334"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
