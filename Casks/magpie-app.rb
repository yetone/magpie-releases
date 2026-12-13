cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6354"
  sha256 arm:   "7b62f845667fc31cfe9f3b1fe759bea99ce28984cf51a3eb6a79822a5bfad123",
         intel: "177795ee293da537f0d1d7953836860468893e7e8da0eb14858b1826826b77a2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
