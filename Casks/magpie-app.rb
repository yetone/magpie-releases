cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8006"
  sha256 arm:   "bb4956239f503710f261cd195fdba358d82236e893d43880eca3450b7853cfd6",
         intel: "91a4204c1927beb56911a20e72cb2b316bc3575c4186e53108d8041160e1e815"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
