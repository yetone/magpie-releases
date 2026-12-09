cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5979"
  sha256 arm:   "b2709d3bf0054fa0a5fc0ac91d653818413a88e1169d950e02ca30e7b5e0c7f9",
         intel: "16ffa9220b16389cd05355a5b558b228a56cfc2ccf7bf8bc752579428a359fb6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
