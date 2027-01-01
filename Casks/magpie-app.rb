cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8182"
  sha256 arm:   "9f4b3f2acf8ce6c4b1902628a6c95eb2306d6a5a8e362686d2260e50d3dbd517",
         intel: "f4fb1f23bd6096ae3ecd84476d085f14aee42ed165ab9f7cced7707f29536982"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
