cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5929"
  sha256 arm:   "508e2377976b14a52c9369ff78ea5342d5460ada13018a7e4dcacdad5dd2f2fb",
         intel: "5a9f78b70673d0fa10257fea0cb2e63ba304056745201d10f6e387d765c3712f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
