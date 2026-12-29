cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7944"
  sha256 arm:   "21d901d44a468beac33f8d332d41902a2313041535c7f138a4884172a46a900b",
         intel: "d17c1c1f0c60d6040291396e271b07e0dbf763307a240afc3b8e829debb0ed97"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
