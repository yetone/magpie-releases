cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7083"
  sha256 arm:   "52e69954eb5d0375afed6c9d08d0d111c732faf74db6a7b2e1bcb2a217f6973f",
         intel: "1421f04e19987603a2b8a88b3165e26e42f44b4fd3bd68ddaaa34304f5250731"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
