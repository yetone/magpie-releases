cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8090"
  sha256 arm:   "6bc448b8cf3ec5c2e42b3968e57d3aab39b0938cff565648ba60d23a54b31b00",
         intel: "d8e7f37fe583ce547e6b578940842491cd5b0225d4386088a872d963e2db57da"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
