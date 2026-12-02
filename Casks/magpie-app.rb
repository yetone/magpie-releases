cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5423"
  sha256 arm:   "800c9cec9988e436e3bc52192f11351f319a7645c5cfc2ccd6a84a06fe3d3477",
         intel: "9a52a536bd2e521e0dbd1c0277953139394a68adfca2d36e5204933de13c21bc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
