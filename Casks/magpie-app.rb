cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7762"
  sha256 arm:   "d34be68da9e18c0bc940c692212e0afd0f2415238de72cb86498c8d8a13586fe",
         intel: "e6b3b82c1576c75c01c4bf10e2ec6edf5bbbafb5f9e9af5718de91db9eb30172"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
