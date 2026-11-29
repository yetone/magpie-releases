cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5093"
  sha256 arm:   "855422fb6a66336a9282d49b0112d8a55bb841ed4fdf73d12cec081d8c8ffda7",
         intel: "7731aac9755b9b4eab07117b905474dc5cc1ef7dae275d72689680da96535613"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
