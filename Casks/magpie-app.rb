cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5225"
  sha256 arm:   "309b18febd1708e033afdcfb11f24cf8d2796e87c5551df9c532dfbd61cd784b",
         intel: "6687e77ec41d804444ae837b27909030e3bd3ebb59f15225412a990dc2d60c20"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
