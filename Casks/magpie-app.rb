cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6758"
  sha256 arm:   "03f800d7c8c131ad7a2fcc80043bfd21347b8fbea0493cbc9c4863e123bf229b",
         intel: "0ad36ab3163b25f4d3eb921818eebdd48fad326d3b0a875fb06f2418865824e2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
