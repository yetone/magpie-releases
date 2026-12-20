cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6945"
  sha256 arm:   "a5c6da52a334c6d6afb894b2f5aabf2c9e16c25d25fa41643570ac377db26e7a",
         intel: "8e34997448f73b012639363c40a3404539fdcb9c15707c71f61e9a55371b3324"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
