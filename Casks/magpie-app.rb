cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6974"
  sha256 arm:   "60c4aeba9b4ff4d99e9da8cc1122619a23e4addb5ed59f1c0822db2db59c8a73",
         intel: "9527db15d7e348bd680738599c9c79f3ba9e472b6d22f400ed7f123de5018ef8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
