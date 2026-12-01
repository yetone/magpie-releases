cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5267"
  sha256 arm:   "afc62a5dc04ba50f7991cef30e2cf3b2a6e0ab93908a1efb4da136c794942a04",
         intel: "1484716f66bd2720ef5802b12e987972d0d83d895b88777481a70e5eb7c44562"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
