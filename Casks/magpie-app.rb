cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6535"
  sha256 arm:   "4c95920fbe357c2ae230434b0b317d4b43faf6f41e97db0bbf01cf078fe0e120",
         intel: "fb560b59ea3d63a4839fc7bb6170fef27a3e2100d887519e12367bd598e349ac"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
