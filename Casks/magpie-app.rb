cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5484"
  sha256 arm:   "da579319f063324ba78facea85978f0105b09b970c4f1a979af44507c70af5cd",
         intel: "354530b3bf231c7ab0db08e696f1fb510d55c81dfc67bd7fc1b2e794d7e56845"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
