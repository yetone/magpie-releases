cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8084"
  sha256 arm:   "db5bce041277bde74b17007b4c0a711884a78b4548df927347bf8c83f68dfee6",
         intel: "ce2e7bc403009169377cf93aea799650b6259f7d70924678c9f03b209f12ac93"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
