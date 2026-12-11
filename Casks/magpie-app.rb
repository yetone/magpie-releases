cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6186"
  sha256 arm:   "7457390ff4e1bd52722d1bf330370c93b0ddd0457d412d7481b9c5d77bfe8c21",
         intel: "008f4126ac1a33d6b0f7fd5cc6b4d9e8331d62a6cff9a013fd9f3530518aec01"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
