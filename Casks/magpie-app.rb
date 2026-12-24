cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7463"
  sha256 arm:   "474533f7ce145e1c6cefef771230ab902eb0b581e107a70908676e9bae9f3cd5",
         intel: "deb18e22b5364927d9d7aba6966eb88e3bf6b2b02acdea311228639dcb19d46f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
