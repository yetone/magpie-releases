cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7099"
  sha256 arm:   "77f90ebee7e74a57e87f8ed361f9fc6962c058189cdf3a927d6ebb2f51c906ff",
         intel: "4713da3dbc739b73bc2154ccf276d2e62e74383b06759e42c5c6883c49a80fd9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
