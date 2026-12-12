cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6272"
  sha256 arm:   "9d3d87604fdcfd1c34df9f3fbccc1fb242028c6a49d0ab4159de78e36b8a1401",
         intel: "ccd552331fe20c12b6ce73535a01a96e703a89b6a36b30c0aa6e15ee39099e32"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
