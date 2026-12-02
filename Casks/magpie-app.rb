cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5420"
  sha256 arm:   "001d7985db51b67633edbe3139df8f80cea18be02cd6f4cb8ead416901a53210",
         intel: "3a2b056d5ccf6b3df26f4d5dac52be2992badf686a2f4f7a6f0d6f6beac938ab"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
