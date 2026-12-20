cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6903"
  sha256 arm:   "eef66300fa042ed37205fa7edf6ff508fcae5ef05c001aa194dc35f7bfd9dfe6",
         intel: "2857128aefc9e477eebfd983706867ba2ed2217bc9d8df33068949c9f87ec636"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
