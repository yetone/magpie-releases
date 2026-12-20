cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6867"
  sha256 arm:   "a4dbc18a06c5121facfa616836da837d3d651f9c233b7833f885da8bd1f8699c",
         intel: "925b6e904944f93668127e2a6e3fd533c96b329148d307bd292ada836b039207"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
