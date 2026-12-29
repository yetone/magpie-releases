cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7996"
  sha256 arm:   "0e0d80d0bc483515bc0c770f0c392ced8a82046ad91ee77d4ae85429cdaf2fa1",
         intel: "5a62008010d66c5215656ffed2bad6b27c030fe81d692894c16f84a8e86432b7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
