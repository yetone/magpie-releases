cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5893"
  sha256 arm:   "9af50e140f9186f62d1bd038c6bb11b1e3de68fd15c434fbc842c3efaf6c8d5e",
         intel: "01f4786e5a7f0df6c2050f8bf7f2114f3d27af8613dd9df04c1b49f2a50a6014"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
