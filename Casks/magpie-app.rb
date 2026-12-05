cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5777"
  sha256 arm:   "865adb6224209ba1a89d0a4ac37caf6d005379b5cd537096606160feea49a340",
         intel: "cd9648c2f359bdf9422e6ac7f9e5df92ea2ff8e10b71b0012c1ba176212c2ce2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
