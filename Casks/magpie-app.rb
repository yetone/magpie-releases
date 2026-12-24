cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7391"
  sha256 arm:   "21a63dab518742417369a5179011669113eec5e471769442379ea5de0b87ec59",
         intel: "a519673ca00dd7e19652c97a20069d98fd4666dbbe2638f80fe95df709ce7e4e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
