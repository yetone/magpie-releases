cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5386"
  sha256 arm:   "e7f66106cc10f9d6f2278d6af79474afbeded66500f14e0eae0f454393b126b7",
         intel: "af719f1921475310bebf5172ee60acd3b12194e7c7e172a5626383abd995368e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
