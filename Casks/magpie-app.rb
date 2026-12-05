cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5758"
  sha256 arm:   "90845e69f6b659be7967cae3b95fb1a496ba57f95b1abad83a18b12fb02e3ca8",
         intel: "c5d5a4d870f9aeb843afe438b2ea77b2b68bbcf8a0225023c507a43002aeccda"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
