cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5473"
  sha256 arm:   "eea48cef4c5ea68e2673ad1d49de821ccfd9ec5f30d95bc850d30a55b276544b",
         intel: "64b9585de691fed405c31a0247b2faf8276d2da7fe5a01843e01b3c5b0ea7370"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
