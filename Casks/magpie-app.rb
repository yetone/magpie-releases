cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6527"
  sha256 arm:   "37ba75d6ea6b148facf802ddad48909984be56470d67ddf259e93e496d76e8c6",
         intel: "de4cfcbde70cfc27f5b6e46c9af4bb91245487e73840e225fef5bdfd3550f345"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
