cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6397"
  sha256 arm:   "ea3d5981b17d8609829f48c60f8cc8ebb13571f2303cf7080bf87d4b5eafa64a",
         intel: "b7822b09c83c0b59443d466b5e8231d341260e13d249511d5896a849426fcf32"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
