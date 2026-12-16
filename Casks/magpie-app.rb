cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6612"
  sha256 arm:   "43d01d755d4d853eba3a85888e5bc598b7d4b8ed0e818a27b99b87925e659dcf",
         intel: "6c0513725b23776001b5bed7779291b3b619c72175a893978d6ab3b6cd625b3b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
