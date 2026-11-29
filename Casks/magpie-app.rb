cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5062"
  sha256 arm:   "13c2ea038aa0f37ace4b5dc26ac88183ed4aa8f34aeebd0ce93eee125262a070",
         intel: "e579fad0bdda296d0a558b2fdec890513d1fe4b2bcb3d206325496668bd178d3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
