cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6415"
  sha256 arm:   "f607bdadd592a36c8ae0259758bcab2536c0bcce73bbee700cf2da15b16e6db0",
         intel: "39e2a9802ff70043730ac10f6b592294d9d8b9599e29c674288a91bbf9e4f9c7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
