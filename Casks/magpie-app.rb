cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8230"
  sha256 arm:   "9a9c5ffab0c064c841595238a77f8afd71191c5ca5326978e077b2ceb7cbcb21",
         intel: "bf763999421546aa5f5ebda044424c33e617a7232954c6fa8b6b60b8f3aa88d3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
