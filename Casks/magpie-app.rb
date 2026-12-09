cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6035"
  sha256 arm:   "22e76e76e1b095ba0253177dd42ed93dc294865dc94cad4a4bd03be06db15391",
         intel: "95a3aac0dd9f271b617a6c05821e7308ebdd518008f12b2ab578d3a406f6e96e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
