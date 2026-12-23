cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7158"
  sha256 arm:   "da9954513010ca41a58a6a7f8d51ea5d6e9ff0c923ce12e468fc1b528bb08295",
         intel: "190778399aa8db59c6223d77cfe90ddd277d3c947a4193d8c15c3312113e22c4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
