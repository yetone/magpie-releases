cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8152"
  sha256 arm:   "7f913a3d8f96f3bb2c8fad51ae6b3efe7e13c1521e1b88fb93af62004068e35a",
         intel: "06782321b4ef34126f8d6ee885e4d9a8fdf1a72316f1e18771f4010f1bf2f2af"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
