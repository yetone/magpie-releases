cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5338"
  sha256 arm:   "cb067ff272951c4eb8215d93536c1d3466e89afd95957bf3ca206ecec8c5d4ea",
         intel: "f66edd8bce2ddf9b4d2345bb26a1d76a743ff71ad0348026363ab209d27986ea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
