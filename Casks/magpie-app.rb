cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7473"
  sha256 arm:   "4fdc559cd25e4df8e888121b477670f5bd60f539e72ceb35d6f8f0bb9d9c4261",
         intel: "b77fef8d5f2bdc82b64e46340cd4a5527a4df8604209449489b26245d1029048"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
