cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7071"
  sha256 arm:   "4560d651653f68b33610eab74d7d30d6ad432b2f887d42238617152d62656dc9",
         intel: "b8a2e9cf9550d69bfe92ad86c8a467129b2a1a83c81a50f941935ff213174447"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
