cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5199"
  sha256 arm:   "f5f1ef95fa55aea9ba4c2559ab2ae06dd091932eb747ec31b57a8cbca808a56e",
         intel: "39b0097c76bc96801ff77cd6e4b09a09137c84f3912885f04a49e4ea53ab7dca"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
