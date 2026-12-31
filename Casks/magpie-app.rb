cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8135"
  sha256 arm:   "dcf263396ffeab4e0c51863f248425ae1754f0ffa2e7dcf09e071f6811a86ce9",
         intel: "ab5aaf785f4b9b167d829ae09916ea2631b708f8c2146d98ac202beaf6099379"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
