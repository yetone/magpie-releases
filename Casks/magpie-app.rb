cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8181"
  sha256 arm:   "a9b79831d1ba7a01f05e97a4cfb98f9e1fa1d51ae39225cfc2001152470fe7d5",
         intel: "4a764e5ef69bd2c1796623681dc282334968c1bb7d5562c9df0eecfbca0e2529"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
