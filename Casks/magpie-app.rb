cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7168"
  sha256 arm:   "ffdc574d4aecf48e16aedf69aeec34e8c331316b2a4cc7dcc0694c578846f258",
         intel: "bce947fc79137c5c5ae2f1110b4ac19f8535204d52d49007d8cdc87cc6e7eaa2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
