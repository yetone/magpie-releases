cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6769"
  sha256 arm:   "35ce3ff5db6236573797636cce0b6944b6ab049998031a047d594e67c7dbec52",
         intel: "f8ab9f2bfea8c9cd466c9cd8d0772337037e5db806e4f379693b3b8092bb1bcb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
