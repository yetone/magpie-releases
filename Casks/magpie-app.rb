cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5061"
  sha256 arm:   "5fcd28e7c9630e08d016da4332792ddf200ae059fd3c0df587398e0c97fb88a2",
         intel: "6b0de51554ee8a9ffbfea26e16b2213e38bcf0e9fdc12b9313ff3e61c00a09d6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
