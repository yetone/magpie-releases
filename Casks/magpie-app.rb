cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6971"
  sha256 arm:   "7b8bc5491b17d221f0c0f521b6f3e504d2e2d7dc03a21c5e28dbf9b9b4c8f961",
         intel: "856286ff6a2cc3e45c7ce3f3f65a9966fa555e5bf31ae7bcd862b61978f9579c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
