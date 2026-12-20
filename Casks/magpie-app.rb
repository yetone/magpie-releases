cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6905"
  sha256 arm:   "2d1a12445c36a962209e3c48d9cbe10f6075b24adeb688462a815b40518d1814",
         intel: "6ed42dbaf9771ef12e16a6b989c029be9547c27f0326e6ee58774c97c6815262"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
