cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6198"
  sha256 arm:   "aacb3be3b6b50703e882897f74659b422c06e355c31ecc261901df0859375a03",
         intel: "f5140d9acdd5811f7f6a7a7a54fe47e5f9b98bafac10e505a9e2b2dd0404746a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
