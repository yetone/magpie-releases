cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8081"
  sha256 arm:   "52d4b2793cce76ea8cf5fef386785f70fa85c0a12951d4cf774bb3ffe4ded69d",
         intel: "18b537f888852668d43d661c7052acf968a5595bd2370e1de8928d058a193a78"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
