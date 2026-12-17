cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6642"
  sha256 arm:   "9361337e9d976157417c2144567a92d45bedf6580096fb887f0740b2b5fec6c5",
         intel: "c19b681c89a5dcae851153019370410133163af0912b664fbf77188be29a2813"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
