cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5584"
  sha256 arm:   "0fd41abfe2aac4fbf36b469b5db964416a96bb1b139ad76069518d181c13a373",
         intel: "d36fdaded0cf2ba197f85b8a26e4b6ec27420e6db739e9a271256f61bcd070d6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
