cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7651"
  sha256 arm:   "0875a34dba6f9b617372651fa7dfd20b231e0bb644efd5deb45622d3dc622e6b",
         intel: "3f2ef0e5d173714bad1244dd7624c39232b502c619dcd1a418b6c2f014edea3b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
