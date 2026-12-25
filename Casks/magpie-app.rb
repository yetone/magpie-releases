cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7661"
  sha256 arm:   "9e24c661f61ae55e9eb280c8978680454eb560a2511d1c0cdc1e2647e2edf7dc",
         intel: "7dc51fcc7eb7431c4a6e4a28d1a3831bda24231063b1b0793034040d605be2f9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
