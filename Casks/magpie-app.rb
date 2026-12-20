cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6957"
  sha256 arm:   "9f7fe66db3fe9e5e427b5c1f53582dfd948bc8bbc9685ac956169a654b946cc6",
         intel: "c38f9dac2395bc9f1497457dadd1d9fd7b6f61109653cb048a02f09f2f37fb94"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
