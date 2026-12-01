cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5268"
  sha256 arm:   "bf9e881dbd4b8cbcdbf689b9f114281228bb7bfd7c05c22bd931bf69dc4db5c4",
         intel: "5647c64f607ac5a9768da7ec0eb3d1f3eba09d11cc2e4a2298c772b758f351c8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
