cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6399"
  sha256 arm:   "456f4bace04e368eb2a6dc1b4df00538dcd9bc0ffcbcedc7a92aea73d047ef00",
         intel: "19f5379da1f79cc3c680fd3b286be41b1f43e88f64a2209696820df0416efc60"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
