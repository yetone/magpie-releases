cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5313"
  sha256 arm:   "74a47fda88aec099bd74bc1a582b1b9dc0d90c9a4e21b922c7859ab42c5ee7ee",
         intel: "ea4c3d888f37c416d1c4e1731019c03957cd4738a966a72336e30b3c2719aae2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
