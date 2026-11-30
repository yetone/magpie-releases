cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5207"
  sha256 arm:   "dfa7925d7a5672e5ce42f46f79bbc3053895db1b7d77c641419669b6dbd63796",
         intel: "064b0c5990835f8da2f780ff6a37d8ac522f07182ed97808e7e9ea421bac51f0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
