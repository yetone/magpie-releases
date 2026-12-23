cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7190"
  sha256 arm:   "996b4b96b1d0b0f8cc1c6d53788d492702a390e44839aa8319f7f6792f1d1c6b",
         intel: "d5d166bc12a005a16d6cb78d4969c5c92650bfa79c1dea2c2623edb21d7fc277"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
