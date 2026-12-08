cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5939"
  sha256 arm:   "30010917d98da9af0c5e66fadb4186e088fbaa161748bb8a6f6766277e6243be",
         intel: "399f502a0f31b5a49a23538c7854259a7ebb7d5074fec9a8ff0740a6bf5d0082"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
