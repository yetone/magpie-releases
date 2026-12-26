cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7759"
  sha256 arm:   "85ec0fca397b572a4c6347fd588071e4b5582d9c6be272de41ae99a38f48c864",
         intel: "9f9a94131ae1301cc3bfbff6c2ce5368eb1af91e313eecb592c96dd15049fee1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
