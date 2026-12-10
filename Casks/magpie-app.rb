cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6103"
  sha256 arm:   "e96ca187ebef72286280defde29441ef0b4683bad0eaef4ef51cb289e694eb72",
         intel: "632dec4a35f89f4a4dd842157ea0c2735b8aaf3e5506f3799540f13224192a86"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
