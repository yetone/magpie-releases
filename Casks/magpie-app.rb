cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5213"
  sha256 arm:   "cadd479365f0f9d894e939c38c632b165e3a8943046d3cc3e3d75c5cf754c180",
         intel: "90873581988e1273cd44c45edb386bd9e30525168631a9c8e3f125caa62de2a2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
