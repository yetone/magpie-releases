cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6231"
  sha256 arm:   "e6aea32c3dd9b14fde2ed78e2bf5e45068d0a782875f76cf6b0722e7513dce81",
         intel: "6c01bd3abeb6d787d2d487b85ec6b18ca55bac59e2df54c36466dff4ab9864ed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
