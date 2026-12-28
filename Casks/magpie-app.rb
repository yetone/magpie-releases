cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7914"
  sha256 arm:   "de5a6dda3c7393beee1bd7b3cd2f817e66cdad17ac6748ec7c533121ff745d9c",
         intel: "a32bfe79a586fdc745703c955564c4e72f7d6e280f972857a377e91063c37d59"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
