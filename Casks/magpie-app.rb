cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5405"
  sha256 arm:   "9cec1ea4001c1ef65e8758cec4737070a99c3162742c09a82682d3f44619b16b",
         intel: "5bf70ee0603a1f9d0485a9c96d3ab07189f994df0c92582dbedb9f847d5e1e83"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
