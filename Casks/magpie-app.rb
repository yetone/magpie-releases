cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8071"
  sha256 arm:   "e38aea1c3e6267291727a93bc753bc55e359a59cafa40a2590aa8f0a591440ae",
         intel: "707c0875fb6b24afe0596119004b814f0b11c1eebe80a6e5bf3ea015bc86ba91"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
