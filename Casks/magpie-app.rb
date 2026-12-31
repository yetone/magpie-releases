cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8138"
  sha256 arm:   "bdd4d1219abe094719f7d21457a9f2479f7e0f24d2c1d332299ffac3e2310f0c",
         intel: "71e88f44b93557c3e6c41745898e21070ea6ab5007a3284ad5bb3090834b2eb9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
