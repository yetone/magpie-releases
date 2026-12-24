cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7458"
  sha256 arm:   "5afe9d4eff3ad8794242a7d0bc131dc752a42abc3e8637d1b8d7a0665ae5fe35",
         intel: "c361c5e48ba3d661d594906ae10f67b101d82cd004920e5aad0e73ad526cea5b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
