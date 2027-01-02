cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8252"
  sha256 arm:   "a49b19654896f25b674a6989054b53bde72b3c8b543f9ca3790ac4b0d53bf9e0",
         intel: "5de46667b9345b9a2e39a13745ae1a3cc94957906c633a992383728c8d67d893"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
