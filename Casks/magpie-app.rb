cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7613"
  sha256 arm:   "466d970e9ab920e2d603ed3a2db000b7c914a4ba1e1eb62dd3d8106565143b23",
         intel: "0b96d8d7b33f32977a014168019cbb062b1a8ef4fc36d42195452c8716c4f4b3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
