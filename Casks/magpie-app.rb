cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5274"
  sha256 arm:   "ceb4d5f14bb49706bf4cbd7f1202bcd732d440f6c6dc05a850607e54ddea6018",
         intel: "81298131b1c09867db72cf4b9322e80fb39b9d102605076138a5003371e3faba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
