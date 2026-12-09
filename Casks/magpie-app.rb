cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6030"
  sha256 arm:   "b5dcd8b4fa1968b8ab19eb7a3926bfd4f24f111b5305b8af9554ed3993e71d50",
         intel: "4f1fec763a5fb8e6dd324bf256bf6fb880e6b0cbcef393a31089c11f03b10bcf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
