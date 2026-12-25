cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7545"
  sha256 arm:   "70f44ca131bb0830ac47538f5b47343ed3b60790e047325ab412e0d1fe19492e",
         intel: "74457b35f82995c016199756ff70657dd090bbf8f9d29b3073bc70e1a0ffd0be"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
