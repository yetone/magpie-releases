cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7330"
  sha256 arm:   "a7b69dda32b245389c80d8b1a0057e6a168abb853806225c61aee7a2e977fc69",
         intel: "a13b020d050b0b8ad3ce93f35aec0de86675573591c124006c6d21cd1f57b27b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
