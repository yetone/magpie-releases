cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5461"
  sha256 arm:   "fe23ed1e3185c56a10658a88e54b2bc198f441670f75e1f5bcb410755edba2b7",
         intel: "fe055d3a4945bff0dfb4adbf9df4d3612582a1708dae3c74624a36163db76bc1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
