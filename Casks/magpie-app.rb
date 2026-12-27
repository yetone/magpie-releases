cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7863"
  sha256 arm:   "9ec010aebb0547710c1ca91728f2f9a5eccdf431c6337fc49cbe2e017a0b9bf4",
         intel: "cb510fcb273beb165c90edebaa4955e70f3b581ba562e6eca579fb3e1a4971d0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
