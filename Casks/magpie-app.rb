cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7263"
  sha256 arm:   "c08f8ba48d2593bfcf36f550d5436dcf16f96ccb46265c9e2ce28fbce2931881",
         intel: "30fc2f27549cde955c961bea598bb4ae5fa78adc0f4ecf7cc02220ef7d83dbb2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
