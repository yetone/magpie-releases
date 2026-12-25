cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7698"
  sha256 arm:   "72c486ad0ca4ffc1c4f78cc44dc395799eeaa12f0557f3fe8559c5f28b8a48bf",
         intel: "b84eff3c762f1da8f9948db24de76a82899ec751be3770bf50d15762abbdd23c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
