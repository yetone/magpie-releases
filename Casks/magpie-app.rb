cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7757"
  sha256 arm:   "84ce9dade64f977eb68f92fc39aaf6031b48b63762f97a4ca627267c5b9f9a05",
         intel: "e5460e8eb1264b15af7cc1e429a49385aec34e1770ac3a3c9724115694f81b05"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
