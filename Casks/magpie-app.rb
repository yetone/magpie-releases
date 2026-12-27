cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7838"
  sha256 arm:   "9b0e5f53c61664fac1e5772db02d2c96ba95d8becc6f00dc03ac5fc3df045c1d",
         intel: "653895f45266dea9d2dc3d7ab198657bb1c07cd8bac871e7fc00a5381829fe98"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
