cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6008"
  sha256 arm:   "f06f68e864e5552f19522293d560235dc82b1d25a3917840e06c5cef16f520ce",
         intel: "60ae437ff7dba9e3b17917184c5fe04accfdbddcff6da9f92c2287547efadbca"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
