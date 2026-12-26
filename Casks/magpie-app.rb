cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7764"
  sha256 arm:   "b32c81ff22e4d12925b1f4e804b67f97143a82540f18133ab91477093fb9ddd8",
         intel: "cccb4745df85fc6ae78fefe21aa70311e849b4c94f548c986776736e9d4f567f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
