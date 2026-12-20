cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6849"
  sha256 arm:   "36a1f7d97b47fb5eedd6e276c3047e71b026875e3ffa4797d8a73e2d26069a33",
         intel: "0fbffc0a55aa05b6412e0441cfb95586f770b8ae9b1bdb78baf6d42a1fb02a40"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
