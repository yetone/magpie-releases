cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6026"
  sha256 arm:   "619e18a77f7996ced46b98c2ef4d679ca7a80e2d5b47ead2b47383fbc8ad2301",
         intel: "37550dc975df4182dd6952821c7ded520c7163246b35723b64ce5dfc9349dd13"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
