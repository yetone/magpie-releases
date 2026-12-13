cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6420"
  sha256 arm:   "f838e51115b0398ff00614a6640fbaf28ebc8b7ff8af5019cc2cded2b8959824",
         intel: "74867241de17a526264718f551ceaac484c84483cbef07ea02c66360422b3566"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
