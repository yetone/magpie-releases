cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5200"
  sha256 arm:   "34b970ad238735fa9b9fe08a8a0c3ab193ef40a70f9c60a7b03cadfe212f745d",
         intel: "b9a508b1298e8202c7e7923e116abebd5fb51d4bbcfdb10267696bc1aff277dc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
