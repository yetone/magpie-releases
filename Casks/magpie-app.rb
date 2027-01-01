cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8197"
  sha256 arm:   "f6db1d45f1f5395c2023d2f2a7b23ed3ee772560870aec50ef4344f9e99d3ea4",
         intel: "91fa192999131b3000eeea98e07e4a4afb0aee98003c187f3416a58eaa29d1b1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
