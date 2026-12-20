cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6858"
  sha256 arm:   "6c61120eabc4e15217c4f82e137efa6a044a9524d7f3512a57570756c8bf09c8",
         intel: "8d19ad89ae01122d42d6e166cdb9e0f77db8987b7a33975c78a216d5574addfe"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
