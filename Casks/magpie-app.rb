cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6298"
  sha256 arm:   "41098ca7e93e325f8e7de3741d9850d44f29f38c5276233251fc4c4bc9ae2acd",
         intel: "46da2629aff512c3e1b9f2c978a07309c3be6c3bcf9ab54d4c467c0441f87e81"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
