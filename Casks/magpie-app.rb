cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7775"
  sha256 arm:   "a61e5cc7847179b1a4268b1ec7d05155e5cea64194acd41377628509655125df",
         intel: "a48843fb025135001bc22e0a4fe210d508eb80a1bdb9ed02b4b118bb771929ce"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
