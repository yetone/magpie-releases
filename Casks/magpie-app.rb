cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6924"
  sha256 arm:   "6e251d3007a2859976412550b6acb69a95c43d444865b880f92d20594076c582",
         intel: "3d5abb4e375239547c57fc261304dcf0ab71dbb1b6195bc2742be14618656a8d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
