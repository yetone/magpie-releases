cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5319"
  sha256 arm:   "9703991520a6fe39a6b9fb1e3cb4cc218f4d175c8ec74a5972b61ca124e5e8f3",
         intel: "bac9203fabb5d3a73a48d801e1124b9fd6b7713a7c213a152a401fc94947c9d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
