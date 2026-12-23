cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7139"
  sha256 arm:   "6c2420175389936f806a99d5dc69e6d0d7be198bd1fb4844ef3e3d4267f342a7",
         intel: "ebaf12d0163c997572f8e1abdb5db1b8067d4a61e4a1c55903b6451b3498b7d9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
