cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5662"
  sha256 arm:   "7042cfad4fe5e0515cd87020ee216a5337284f8f5d62a140d566c75efe41ddf8",
         intel: "bc7b13387e815a740db0e5f8118800c32f759222e23d0e0bd9d801fd762ab011"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
