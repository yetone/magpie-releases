cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5397"
  sha256 arm:   "46b9219df283f9b2562b25f2518f6c049235e375570c23425cfe1d5ebb81d8ec",
         intel: "e48902584f4e904ae93e8b13bdef7e038d4551fb4e2a5f354817f365afb328ba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
