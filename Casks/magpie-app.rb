cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8026"
  sha256 arm:   "7a1bfcd2d8a188c2d2c05f3818f01bf178a3a627e33cceecc2610822ff25bd1c",
         intel: "49031e271f772c2ee9e62ca89193acbb4694a4c9feb788ce6acafed306684f40"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
