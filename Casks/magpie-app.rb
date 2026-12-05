cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5780"
  sha256 arm:   "af980efbe2519d42e372e102f7c3ba365296d34887b1f27ef706c7aaf239d1fb",
         intel: "f6e48dc868768f6bc285f1a0694a73379d82d3822a6a127acf320c298d8afbf7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
