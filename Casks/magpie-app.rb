cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5897"
  sha256 arm:   "baa4d0449655cdd4a858953cb53ecf725891b91744ae3a28a9ffe01ea15e929d",
         intel: "1f982d1d64b42a575af50f78544039c3cee9c5b9a0d12f4570e52795945cc3b9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
