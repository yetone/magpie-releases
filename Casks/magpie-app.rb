cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5985"
  sha256 arm:   "3bd7a3f0108927c969caace67db1c4c1a35c05f536c8f027390cae09d04f7aab",
         intel: "0a1e38eb15a2ea43a9b8a6d4b86da5cdf2339f8041cbac91907092d1915baee2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
