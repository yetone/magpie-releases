cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5081"
  sha256 arm:   "3dd1778198c832be758caaff03b4a7209bf712d344b187d71e8ac39eb12f77f2",
         intel: "fb12f0b9a781e739dbc6f3e415c981dd97d65b67da4cec0e5c76ad9b1709bdda"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
