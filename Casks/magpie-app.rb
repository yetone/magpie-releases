cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7780"
  sha256 arm:   "cfa5ad39a54f8436dd2d3871f717522fe36965e4b7df52e246bf6ee92b74572e",
         intel: "fe22385b92c805a25b157a797566d440bbbca12cd366bec42cf4bdc4f237350f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
