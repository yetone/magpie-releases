cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8047"
  sha256 arm:   "4e12199b994ad204d32221c597938177cda7bd56facdb337d393655b6f6ff301",
         intel: "3d9d9dc0ba5ddf803d98c67daabdd84f1707075af889cb8d8c807fc51b63a68c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
