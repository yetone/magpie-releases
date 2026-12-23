cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7189"
  sha256 arm:   "6310eb77e76488248701d127748d0cc57d36439758a74f07ef30c9fb5cb5c78b",
         intel: "9da95250f8a219082363098e25869855bc54fc802738c9a645ff755da0d03902"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
