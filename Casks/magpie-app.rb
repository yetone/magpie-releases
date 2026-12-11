cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6232"
  sha256 arm:   "cba7c0347231960f9149cbd41876ce877fd237a231d009e788ab290ceced2d31",
         intel: "e86c56165269429bb6d875f4ec5ce2a2fc971227c6d9e4a7d6652bf16fb8deb6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
