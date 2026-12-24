cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7420"
  sha256 arm:   "a1498033617db2cc01a64cd7c34c0e4b4865763a8eefdbe038ab9fa751b745c9",
         intel: "f66a16d6dc6c64ea8be7429538e892d7f7a2cf9c4c961fff4a9432bd2e0652cf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
