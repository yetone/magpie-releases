cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6640"
  sha256 arm:   "5ce824af2152293e72c4e33878f929635c493c0dc408998bd792765e3c0c3e4f",
         intel: "3239e26511256e0922b5814d15c318449144125aeb5307e8a05550a51d2e8777"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
