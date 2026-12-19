cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6777"
  sha256 arm:   "ae876b190e755cc8b99c2131fa6d5759f4c279eeb9f95e26fa78e2738b8d95fb",
         intel: "864940b0f12ff06a312c33ac854b31542ef84bfb53fd5ba5c8ca26f9e6f70140"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
