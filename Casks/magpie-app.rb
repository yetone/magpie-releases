cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5086"
  sha256 arm:   "a52ff999d088f15e8bed1898750d74211f5a5d0ad4ebbfcdcde1edb360cd0495",
         intel: "6b51ae2d92b9cc01e09e7d7667af327ac29aba92ac7cb3e0e1662dc471b2f65d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
