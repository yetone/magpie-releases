cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7373"
  sha256 arm:   "1c21a623725b00423fde829a27fd96db75eea09efc204b6d2f73378be528b43d",
         intel: "7a170934b96cfcdefdceaf32b784b809bf791180e67e67ce0711a1ac41e4aa0b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
