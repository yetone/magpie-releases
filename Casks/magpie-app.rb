cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6393"
  sha256 arm:   "07eac0ac89cd8ac7e888881a43814dba17c7ddb9d69a3cbacd86615019492fdb",
         intel: "a5db32ed32a363cc24615cd9691d3353fcd471d0c42c12b78c3f444b766941fd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
