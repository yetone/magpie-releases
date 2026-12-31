cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8143"
  sha256 arm:   "fe492b85ee43d3e3bb40457829648a01fbec3cfbf29f4586012ec5674cf8bbb0",
         intel: "bd4d7a26790b8e3ccb81d8de1561e25c7dfc1d0e1ae710435ad9f2ee4c855efc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
