cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7938"
  sha256 arm:   "7cced62264d9ac4fedd341e1dcf51e4ce8cd070fc40f2704d34f21ad3ec6fdd8",
         intel: "8a782410b80758cd40816b9f8da709512b90627aef54d67e9312d0342f518b73"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
