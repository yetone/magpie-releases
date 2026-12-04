cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5573"
  sha256 arm:   "c6025b6a7018195814313dddccc12f9e0737b8fb914df1c055a58d5395f5ec6c",
         intel: "68c6d55aa8da1cb7bff128147a4f12ad2efc0afa37e7da467a540f19b9d4dadb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
