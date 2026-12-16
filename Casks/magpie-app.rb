cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6624"
  sha256 arm:   "6f98904c7663a22a1eaa60d3fddcf0fdeab2a0c960f3de2db5b87e82741e698d",
         intel: "c38531b3a437b8aa25ba468d894e5cf882a071f98535a5792a0911ac4179d2bf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
