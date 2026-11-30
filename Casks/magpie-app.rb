cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5223"
  sha256 arm:   "a42c969b260ff5b3299ea29edbb8a5ddfbeefaced70bae14330cca8d76598dad",
         intel: "22135446c830c3d7e1975d06afa698f59de7a6aa397f7968b2d1ca5e5f53afcd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
