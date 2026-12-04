cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5575"
  sha256 arm:   "a0f0ad6c51980dbc76ef100943d44819206a9f857494c2fb7bcb3e5faec78d71",
         intel: "ed984d79beb792310c5023f471a3acf06de7616672ab5801f18a973e80f3baa6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
