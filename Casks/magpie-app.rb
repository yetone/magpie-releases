cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7433"
  sha256 arm:   "7095aa803f7cc9b81083c507c32c35993d3c86ca4cc52a9a1cf5216eba538830",
         intel: "9d9ef3c173b4bb83602868883b8a82b1bdd71f2901f71ef2d3fbb15586518dc0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
