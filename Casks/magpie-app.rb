cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8268"
  sha256 arm:   "111569548999ae44e89ecfd804fac0b7faccc2a4ea37d4b94cb96f6e3b751f12",
         intel: "d6e2e116441e80b02c3888b316c55828689acc2ae776f5bde5044ecd2d2433be"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
