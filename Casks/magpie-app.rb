cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7427"
  sha256 arm:   "63d7a814a20091f4fd9fc3d8e5d1135cf038c68b8bf424bfc831c2320ba5cfc1",
         intel: "b2d8afe6cfd745d466bf58c0d0e46f9456023f3438f576552388ffa87c2a8389"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
