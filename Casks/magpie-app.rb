cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5924"
  sha256 arm:   "7e4016f1e2dc1644a4c8dc8a1260a02adabd517a33ab994c9485b9d39ef6a8f1",
         intel: "093388a23a41aaacc19a81fb158d19e65ff40cc5ee9f3ba81c9da415e147cfef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
