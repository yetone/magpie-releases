cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7335"
  sha256 arm:   "a6a76a82810c1ac0b0f92904fc796893fda6e8a3e04ac196b4c010cf6ae62036",
         intel: "9f2feaf238c8164f4b8f0f0bc5e34fa3428a3ffcf2aaac2f39804c1c130cccad"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
