cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5296"
  sha256 arm:   "800e3d5812e932eba46e3c9a841ef648b2c9c8177a2d296d8e38be4ac8132d60",
         intel: "3a95a3960fbdbd9d7bc34d4a41e0075bb820a46045322b8becbc04b697385ccc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
