cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7552"
  sha256 arm:   "37a3bf3b5cc00f5818ca11693166ff680f34eb38ffcce8c41591cd9d054fe214",
         intel: "7af4d7811a7b23e3526e186b17a0bf5d6303f7c4b46974d14be7ef2433635cf6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
