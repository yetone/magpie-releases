cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5862"
  sha256 arm:   "ae8d2793f859c6b4b48e169cf06629e1a1162aaeb40ff56c487bdcd4ae025cc7",
         intel: "c2fe3c2f07915e3fe1db16662b4ce0c94c6e216dc67df8bc857ada90215df1e2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
