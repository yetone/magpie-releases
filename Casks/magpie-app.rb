cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5138"
  sha256 arm:   "ed6eef1a352c5f8a8c91a8889fb3498897d36f44247f4b78c048385093fac923",
         intel: "b9c49eb1331a53b78d02c314c9983f21ea1639caa7150b36e0a9d4870ee0ba6a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
