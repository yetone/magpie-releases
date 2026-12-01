cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5243"
  sha256 arm:   "3d9c4d896ffe1a07020a4c47a0bab629e2e77bf073dab5a524805d36a4d3f18e",
         intel: "8ffdc21f357a185fdc872fa0f00a5567581e631b6471b32c3cd6e0b425b5f5d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
