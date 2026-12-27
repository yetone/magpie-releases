cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7844"
  sha256 arm:   "cc1379c689a3ba31cab94f91f25dea6481a3faf21cfe9a0ed94da7ee6d2af967",
         intel: "8bdf9790178eed4ec8975b22c0d2941eeee07e2e2fd7c6d2210e7b575ebf4f8a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
