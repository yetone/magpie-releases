cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7037"
  sha256 arm:   "56170a5536fc8b3c6660881548539ce6bbdf2181984f0db82a795f943452ade3",
         intel: "2eced43fd51173e313e29d354ac43dd9cad673d6f34339ce9f6c4a60e88d5a53"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
