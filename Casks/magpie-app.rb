cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7500"
  sha256 arm:   "1b5ea7d45b9168a97489d64637c4daf5129fbc1690ee2df0f8a655a2add588b9",
         intel: "034e7742cb7933556e8ac0b40e4ed79b38610d539372d4d629cc560eadb37b5a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
