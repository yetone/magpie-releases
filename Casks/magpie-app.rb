cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7991"
  sha256 arm:   "ee9c80e9998fb606719497db872e2c026f154a561bcbd696b6931317f90923fc",
         intel: "6f808fc0a2fa89a92003da5b5c4110e3bd9bc36514e990564aed17b6e5899486"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
