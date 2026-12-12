cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6271"
  sha256 arm:   "69a007b7261ca7d94b04dfbbc1217f6fa2249bd20b198048582cb3fd99685d2d",
         intel: "2dcee03bf9c553a0706cb3d1310fc9797ae9e1cc8efc5d63f17155b0a002fc34"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
