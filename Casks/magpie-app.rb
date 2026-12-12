cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6305"
  sha256 arm:   "13eb7e7727d70270670d2a0fafe9ea184f5d72271304f5573fce9d28205ebb28",
         intel: "734381c89906a94f93664ab6c0b6764844eb5fcdbd5b79b8725cce3edde9ceeb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
