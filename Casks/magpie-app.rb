cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5537"
  sha256 arm:   "fc5853ff29c6c492ba4ed7c1b44c3ad528eeff871c8aa2d1786fd32aa89b5d76",
         intel: "6cf340e933373d9425338b87e66db845321c46378ece5476500b7b7f81703056"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
