cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5082"
  sha256 arm:   "0aea5fd0d5a047284eba8afa5863597ad836deac5bb7f432e68c8a9fd9e8fd07",
         intel: "f1b7f4337dbf45373672a11e97fe35c8ecec109451f04b3e11c6dae3494f0162"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
