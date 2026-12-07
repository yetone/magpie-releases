cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5879"
  sha256 arm:   "ffbd8ee399a2e7cea201c93635dbf912c2971a2c7f7a04fcda9583c59b762d5a",
         intel: "9c9ceb8a9f76922b64f3888cf7373dbf3d0bb1f01d0a159c4c313f65ce68f297"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
