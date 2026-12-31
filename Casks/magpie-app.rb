cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8140"
  sha256 arm:   "3148daca448e2ed5b699c9c2384ddbcb1f3e3378b04b6e4a359d440288e97e66",
         intel: "0f714e36295110e15853f1bb2a6ba99fa3ba1285775ee9276818fdb5f80e2592"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
