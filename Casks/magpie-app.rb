cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5154"
  sha256 arm:   "3eec5cd979deeab9f09766fd6b65d5f4f6391a3b1b504d332c1548bfcf813cff",
         intel: "6689cc8292b1aba5deb7236551f576e1c422ac388c2a7db2011d3dd8e92dad99"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
