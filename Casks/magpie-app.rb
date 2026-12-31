cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8170"
  sha256 arm:   "faf9d1166b563cf6b420d722c688cd9bf877c150d0dbeeab6108c4f3d031ecdb",
         intel: "2d6037773a68ce9326049ff64bf62d1dbca153efe0e1a86937063dcefaab19b1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
