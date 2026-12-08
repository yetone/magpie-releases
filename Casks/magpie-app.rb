cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5925"
  sha256 arm:   "a3aa502314e3a23798b215a958b0bd913021bbf1984c9a48f6658031be872c89",
         intel: "f0ec58a3207949c5350b4fc19ed9a735c30156ced1c092699868b3530663a86a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
