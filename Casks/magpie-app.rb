cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5598"
  sha256 arm:   "3631e014dbf28b9f3d05343dcbe566cb75e4d8369d316a7f6c511d6ff84490b2",
         intel: "59da11f7ec3210506545f7f4e50b83c2dc1fecdb6f7c6bd793d6b678f7e3fab4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
