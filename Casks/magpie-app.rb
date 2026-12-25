cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7672"
  sha256 arm:   "0985a8f429cf9585a3d2991c786f018942b522e1cab3f134135510dc3cabdc63",
         intel: "599566d305107f578799a059861a87b2bd3969c96ab7c28e73bdf59735b062a1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
