cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6044"
  sha256 arm:   "2f91c790894ec338bdccf4f1c0bcc34d6273008cced16ba9cbeb98125497275d",
         intel: "321508f7df9efc70b457087935d3eb3c689f257ceee3187c82655e891ae3911a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
