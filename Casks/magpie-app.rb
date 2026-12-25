cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7645"
  sha256 arm:   "8a01caa1260d626850ed6cfd77c9e2fd3eb3b315597a1b006133d3447cddf95a",
         intel: "fee8f810e0309e0ae71bd66a53fdea34c3590c9a91c7db473d53879b04ce7a04"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
