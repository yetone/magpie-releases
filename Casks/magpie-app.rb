cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7737"
  sha256 arm:   "bbccdd3e3e3094f11611fb284c7e22bc6e01c801595510380ec91c9bf7227ad6",
         intel: "9ad08fc5d22c6a9eb379e62d5981d0dd2b4d40c108d7fb7398f9d5ecc5086ac9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
