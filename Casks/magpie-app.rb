cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6262"
  sha256 arm:   "fbf9f34aff6ab2d96ab10aaf3ae75442e95a5feeaaac916ab4d4e067796550a4",
         intel: "50b718334e473a756c9767b4c98056a59215a306d710ca5a6ae21460ad2d8212"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
