cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6623"
  sha256 arm:   "8106c73a35c2b9adfd26d4f1a7b4309023f750f0b16194c91763a7ca4cb24499",
         intel: "c18c29426711bceb0ec4fdaf1121d9cce52ff4b3f20ea0e5bf623148dbe6d01e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
