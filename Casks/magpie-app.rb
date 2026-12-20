cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6908"
  sha256 arm:   "bd07b2ac0da9610a9a2644c6d472cf68d757b63e4a7031d03a65eb93a5dfe2b4",
         intel: "6817aac238166f31821f26efcecf74e51fb46d9fe20f90d188b3479f71334e69"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
