cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6600"
  sha256 arm:   "d8b5e8d39442ba53ffa2cc28e15791bf8509c417cf3d86fd2c6c28de06cf4fa6",
         intel: "7ed16f8b2175af51c9051b71dadbc9b4b443c92f12e1075bb2ed8441a72d1764"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
