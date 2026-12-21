cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7015"
  sha256 arm:   "0aaf9abfd8653560ff65b19a52996815d7166be4e92e3522358125b0ef864f30",
         intel: "0336657b67bbb37640c78b5b467523829d80a15c7928a0c1de92c0cce7609b1d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
