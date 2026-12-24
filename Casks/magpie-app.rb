cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7526"
  sha256 arm:   "35012c356d3907275f859cd0fc8819b0e588196f9b1a00022d728f2a4168d97e",
         intel: "3046c00821367127362731aff8661b0be88d3878c073c786cef15da65ae7930a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
