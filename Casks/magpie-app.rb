cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7852"
  sha256 arm:   "d252f18c7f4b0df4fa1885b18e596b81c9163cd97f9ae8304b4bb05a131be391",
         intel: "ed6a383df9ceecafdd196febb7acbfd235ed7d8a0830915994ff00905e0cb3d6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
