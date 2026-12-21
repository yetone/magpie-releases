cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7008"
  sha256 arm:   "b90a7a903afcee58a898940b07c7926575e62ef2c6cdeee5b26c721b724c1459",
         intel: "fde898773ec380e8ecb849d26e9912405aa0bd75ff99496516e2b755d4b28919"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
