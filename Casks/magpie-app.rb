cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6321"
  sha256 arm:   "b5aa62cf1b08c76b2d3498e669519f3d0ef22cabd80b60acf3fcba539464ad15",
         intel: "9df44cc80602204148346a4f21c8b6054ee2beb1a8d6c3d91361c1f97f02bfcf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
