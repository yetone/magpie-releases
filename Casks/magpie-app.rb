cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5301"
  sha256 arm:   "37fb79378646dbe06916b4968cf3d891e73ffcca04dfbb1ec3f17fc20a504c61",
         intel: "3c741b4e89dae3a7f9a4f3a8b4ab4d69dcb45104b76ab45f2783a67551cfb4bc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
