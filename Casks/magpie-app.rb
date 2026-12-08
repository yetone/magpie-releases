cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5978"
  sha256 arm:   "b8580d3b8f003ebd988adac0ccd1f9480b6643fb1ec1e37b3b7f537546f0f3fe",
         intel: "b07dddf411ab6681992913955b0e164ff7ac4a28af8bbb88cbcf753b9fca0f5a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
