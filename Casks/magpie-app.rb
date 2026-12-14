cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6431"
  sha256 arm:   "79a9644a712d98862c2adb00c17b48077edb0584aa4d19116dd9add6235e62b6",
         intel: "5048292e37d77f4eb58fd31dc9613c86060d1f4439692cb3864c52622fb4b5f6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
