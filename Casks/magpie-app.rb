cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6732"
  sha256 arm:   "3442c4bf0e8338247f43fb1de33a0eb7817bb0e9460ab52c08aaae0229a727ae",
         intel: "1b5e9783cea7f45b1eb87167dae72166f019adc5fa18ff14935d22d97e98a76c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
