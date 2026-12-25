cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7693"
  sha256 arm:   "ff404a87913359fedc38015d35193d8f8fbc71aabc93abb4febe900946355b51",
         intel: "b4e4acaf65927991e1b089a9dc786d0c3f09be27a548fc6d2c608bd0d3e6d598"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
