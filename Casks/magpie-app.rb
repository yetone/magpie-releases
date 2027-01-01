cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8199"
  sha256 arm:   "72a228da1dd978b9cf2174c608308f86a0262e00647612ba4e64d8db62ec2df3",
         intel: "f99a94527f2e8b11211a6cea1ed68505a4dc3aad7cafa09104aab6e961698e72"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
