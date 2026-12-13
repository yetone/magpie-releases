cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6388"
  sha256 arm:   "93d2b2461e2c87b066ac995591bf8f30ab488176884e0968ff8ab05e9cdfa64f",
         intel: "3f298984cecce5b30f15b1dcfa5a0e755160c05746f3bb5e9949c253edfa72b5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
