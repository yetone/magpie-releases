cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5137"
  sha256 arm:   "092c83dae130e245d093bd2ddbb68bcfd48e1fab0ff12f715c0de02a0eccc1a2",
         intel: "6586c16381e463278a1df8c60dd044e0b9c056caae8deb783d5b3fafb3457e08"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
