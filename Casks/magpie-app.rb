cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6710"
  sha256 arm:   "01f659786a5107b49691b6abf0d6c33945ba10f2d173dd46d3b2c5830d1e74d1",
         intel: "a5348c246d90b11dd5543fc43aa95399cfb0a7dcc87212a1ac4163fadedb9df1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
