cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6997"
  sha256 arm:   "006f402e03ae447c5691df453e53c2105b7f6e5a60e6b5eef979bd0e06fa4b46",
         intel: "8d4b32075c85cd3da754a149abb94dcf24e7a341ee609aa8d204c78c0e0a7d36"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
