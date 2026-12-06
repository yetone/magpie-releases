cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5842"
  sha256 arm:   "af636ce3e3a757ea1702da4ac5a0a976d169e3ea3731870f9fdd3380d53992d8",
         intel: "ef625c92b07b20365948631bed7a1f683b390708f8ddf9bd2037ff9e81ca61a5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
