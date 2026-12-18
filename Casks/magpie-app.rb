cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6660"
  sha256 arm:   "f471b03a26be5ca1b93ed79d8d18fe230911e12a7c1ea662fc0529ebce9ddbda",
         intel: "d9d3dde97bc45f2ed10c6e2004f92630d35628133a4fff551121b8fc129169b0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
