cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8053"
  sha256 arm:   "8fa9fe30f166ce493d0b7c20d092c10e7334ae549b1627dfb019347ca2d44d28",
         intel: "ba736cd15d7d156efb7d732ea38560f7cb649c7db3f482651a7dbc0b9292651d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
