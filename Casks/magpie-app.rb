cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6907"
  sha256 arm:   "bf2425737c9711915dc1dd92df35350ce84af4c874eabb42f326613a72e21567",
         intel: "c13bb95bcfa46a8e7cd7a9e8691348cf35dceabbf2068ac7a4227e013d2c617e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
