cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8050"
  sha256 arm:   "4cc32d2763b1b13ae6214d24beb6366087d64b4af2eacafb007ed7dd7b71a3cb",
         intel: "ade93c5a85d927e44cf3981a135a8841e38177bb91b4069a21c6473ba88c72b7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
