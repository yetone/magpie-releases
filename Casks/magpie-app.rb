cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6781"
  sha256 arm:   "ef4b03968d8763fac62b5f92e4872818fd724496c7634534c47835ef9b844466",
         intel: "38c41f68ffd3a6cbc245157dea17162d6d1eb81babc0cedee16cf3d09e58b53a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
