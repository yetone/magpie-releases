cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6088"
  sha256 arm:   "0e2a85433ccebcc8130ce3e3aa8f7eb315e5fa1b5b3289cc3919ea8254a83205",
         intel: "a8e04aaa8f27e7d762a41cb3f3a75712eb4c6f8911e97d4987df9ddbf3923a0b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
