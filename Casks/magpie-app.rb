cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5362"
  sha256 arm:   "85243cfe4677b0529fbfb833b532300b3236d8942f641675c47bb1ca05046168",
         intel: "a0dd62bdbdb76b7b5cf8bf55e33bfab8c14ad80daeb7cf1236c9b686f46237a2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
