cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5576"
  sha256 arm:   "389c1ea4c73be7648a3fe76fc9da90239ff27a98fd8dd6df58e4c676dac227d6",
         intel: "cc1ca5f295749d09a7078ce19dc4fb4b3446716f7220c67318e95a7c613ecb8a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
