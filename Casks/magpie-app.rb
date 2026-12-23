cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7270"
  sha256 arm:   "a7e7e62891cf77a0cb88d1e428fc4fb01c9f2bd17a2b1bf9ff15a43c5f45c00b",
         intel: "17d9b60578c2a648e71ee195e93ea98e6ca3ab7b3b768f9f5e988c4947eb5b70"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
