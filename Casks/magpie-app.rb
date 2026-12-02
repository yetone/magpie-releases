cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5344"
  sha256 arm:   "be61700c67ee3d70f46c55c2d90853e24a3444b5f01cbdb23c1b652980e67fa4",
         intel: "e8b7490c3642f3c925fd5b1ef7376552b82f3b417596d27eeadb1bf5910c3320"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
