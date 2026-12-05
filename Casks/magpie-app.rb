cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5775"
  sha256 arm:   "f1b7b6f277f0457c25280afda67e10d436d17097a8a6b0ef4936907d2a3ee69a",
         intel: "1a58dd0f1e9b8851756ecfcc0e4e8679ec6f7123e90feeac31c1f7b64f41f5f5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
