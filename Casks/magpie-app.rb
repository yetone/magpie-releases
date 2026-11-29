cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5074"
  sha256 arm:   "d5dc27f87ad570bc415de17e9bafeadf7ec6b2949ff4dde3733985b823d82d8b",
         intel: "3d8a64785414e167ed35eb66b140b103324a6b3bc033e146d790e130d09eb8ce"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
