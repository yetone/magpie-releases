cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8276"
  sha256 arm:   "0a953a8f9a649ee5da86d65358cde23d45675a41e479e464e64cc6da59b1a4ab",
         intel: "3c1e8aea8252b735878f1989a06409d4ab75862e898e0f42b6b0d16c6c2e2959"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
