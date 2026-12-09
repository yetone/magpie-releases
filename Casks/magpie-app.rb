cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6019"
  sha256 arm:   "2d2af2a0909441dc8af22813abb3ef65a0143dc0066f63f9f162181085eafae9",
         intel: "e6adc4c3d507c26ed7afc6b940d7e9d5f881a2d49bae41ffedaa2f39ab4f6c2c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
