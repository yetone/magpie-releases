cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7138"
  sha256 arm:   "294ad9220f3e1eb29e63f8dbdd9dce7058b977e77276a62aa101260855543d42",
         intel: "0f234cfe13e15f0f423a8c325ca52723cb52b88f58bd993e071d4237b65aba1b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
