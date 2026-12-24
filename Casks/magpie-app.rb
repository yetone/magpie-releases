cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7521"
  sha256 arm:   "6fd9de38c185806f97cb5eb18dc021f4e85d4ed28956888b43b5b8b273443911",
         intel: "22640bbf56dc750f495a8eae90c814ac43620229fb74597115bf119a4468d633"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
