cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5578"
  sha256 arm:   "eae37c1ee2e266b2b2d0f1b97e7ec1421160b0ee062a6c525f3f2d4574dea940",
         intel: "2956e9e44673213cc1c31eee26a4ddafea39b277101ffbe506fc507a0755a184"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
