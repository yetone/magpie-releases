cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6078"
  sha256 arm:   "33f11b6da7d5c6ec75ef365662aea3566d9771bb7292cfab9d65c1682377e606",
         intel: "70faf344752ea7f3e87f2966eb976f2af0b2e409be26fcba37c4ce7eaf7505c3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
